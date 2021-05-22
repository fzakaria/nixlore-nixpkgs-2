From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: harden systemd units
Date: Sat, 22 May 2021 13:50:32 +0000
Message-ID: <123258.r666183566@nixpkgs.nixlore.dev>
In-Reply-To: <123258@nixpkgs.nixlore.dev>
References: <123258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123258#pullrequestreview-666183566
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @m1cr0man I've updated the `SystemCallFilter` and added some comments.
> 
> I also added `ProtectSystem = "strict";`, so now paths you want to access need to be added to `ReadOnlyPaths` or `ReadWritePaths`. Does that sound reasonable to you?

Yeah so I've just done some testing with this. We [prefix the postRun](https://github.com/NixOS/nixpkgs/blob/ca0f0212c2623822d7fa0254e844a1f787498f01/nixos/modules/security/acme.nix#L264) scripting with "+" which [from the docs](https://www.freedesktop.org/software/systemd/man/systemd.service.html#ExecStart=) means it ignores most of the hardening being imposed here. 

I modified the postRun test such that it writes to a file outside of /var/lib/acme and it was successful. This is something I would be concerned about breaking in existing setups but with this test I would be confident that they won't be affected.

Happy to see it merged now, but if you could apply this patch so that the test suite covers what I'm explaining above that would be great.
```diff
diff --git a/nixos/tests/acme.nix b/nixos/tests/acme.nix
index 6f98b0da378..edd387cae0c 100644
--- a/nixos/tests/acme.nix
+++ b/nixos/tests/acme.nix
@@ -105,9 +105,9 @@ in import ./make-test-python.nix ({ lib, ... }: {
         security.acme.certs."a.example.test".keyType = "ec384";
         security.acme.certs."a.example.test".postRun = ''
           set -euo pipefail
-          touch test
-          chown root:root test
-          echo testing > test
+          touch /home/test
+          chown root:root /home/test
+          echo testing > /home/test
         '';
       };
 
@@ -375,7 +375,7 @@ in import ./make-test-python.nix ({ lib, ... }: {
           switch_to(webserver, "cert-change")
           webserver.wait_for_unit("acme-finished-a.example.test.target")
           check_connection_key_bits(client, "a.example.test", "384")
-          webserver.succeed("grep testing /var/lib/acme/a.example.test/test")
+          webserver.succeed("grep testing /home/test")
 
       with subtest("Correctly implements OCSP stapling"):
           switch_to(webserver, "ocsp-stapling")
```

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
