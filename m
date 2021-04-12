From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networking: use one line per IP in /etc/hosts
Date: Mon, 12 Apr 2021 16:07:25 +0000
Message-ID: <119236.patch.0cc33edc9a93@nixpkgs.nixlore.dev>
In-Reply-To: <119236@nixpkgs.nixlore.dev>
References: <119236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119236/commits/0cc33edc9a93389b87b437107215e2a601efa6ec
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From hosts(5) (emphasis mine):

> For each host a *single* line should be present with the following
> information:

Prior to this change, my hosts file looked like this:

      127.0.0.1 localhost
      ::1 localhost
      127.0.0.2 atuin.qyliss.net atuin
      ::1 atuin.qyliss.net atuin

After this change, it looks like this:

      127.0.0.1 localhost
      ::1 localhost atuin.qyliss.net atuin
      127.0.0.2 atuin.qyliss.net atuin

Having multiple lines for the same IP breaks glibc's gethostbyaddr.
The easiest way to demonstrate this is with Python, but a simplified C
program is provided at the end of this message too.

	$ python3 -c 'import socket; print(socket.gethostbyaddr("::1"))'
	('localhost', [], ['::1'])

With this fix applied:

	$ python3 -c 'import socket; print(socket.gethostbyaddr("::1"))'
	('localhost', ['atuin.qyliss.net', 'atuin'], ['::1'])

As a higher level example, socket.getfqdn() will return 'localhost'
without this change, and 'atuin.qyliss.net' with it.  This was
responsible for my Mailman instance sending mail with @localhost in
the Message-Id.

C program:

#include <err.h>
#include <netdb.h>
#include <sysexits.h>
#include <stdio.h>

int main(void)
{
        struct in6_addr addr = { 0 };
        addr.s6_addr[sizeof addr.s6_addr - 1] = 1; // ::1

        struct hostent *host = gethostbyaddr(&addr, sizeof addr, AF_INET6);
        if (!host)
                err(EX_OSERR, "gethostbyaddr: %s", hstrerror(h_errno));

        printf("name: %s\n", host->h_name);

        size_t n;
        for (n = 0; host->h_aliases[n]; n++);

        printf("aliases (%zu):", n);

        for (size_t i = 0; i < n; i++)
                printf(" %s", host->h_aliases[i]);

        printf("\n");
}
---
 nixos/modules/config/networking.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
index dba8977e482c..c1fe9d9763b6 100644
--- a/nixos/modules/config/networking.nix
+++ b/nixos/modules/config/networking.nix
@@ -170,17 +170,17 @@ in
       # resolves back to "localhost" (as some applications assume) instead of
       # the FQDN! By default "networking.hosts" also contains entries for the
       # FQDN so that e.g. "hostname -f" works correctly.
-      localhostHosts = pkgs.writeText "localhost-hosts" ''
-        127.0.0.1 localhost
-        ${optionalString cfg.enableIPv6 "::1 localhost"}
-      '';
+      hosts = foldAttrs (a: e: a ++ e) [] ([ { "127.0.0.1" = [ "localhost" ]; } ]
+        ++ optional cfg.enableIPv6 { "::1" = [ "localhost" ]; }
+        ++ [ cfg.hosts ]);
+
       stringHosts =
         let
           oneToString = set: ip: ip + " " + concatStringsSep " " set.${ip} + "\n";
           allToString = set: concatMapStrings (oneToString set) (attrNames set);
-        in pkgs.writeText "string-hosts" (allToString (filterAttrs (_: v: v != []) cfg.hosts));
+        in pkgs.writeText "string-hosts" (allToString (filterAttrs (_: v: v != []) hosts));
       extraHosts = pkgs.writeText "extra-hosts" cfg.extraHosts;
-    in mkBefore [ localhostHosts stringHosts extraHosts ];
+    in mkBefore [ stringHosts extraHosts ];
 
     environment.etc =
       { # /etc/services: TCP/UDP port assignments.
