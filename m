From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] nixos/nghttpx: add python, openssl to `path`
Date: Fri, 11 Aug 2023 18:32:35 +0000
Message-ID: <248568.patch.65496bbff4b4@nixpkgs.nixlore.dev>
In-Reply-To: <248568@nixpkgs.nixlore.dev>
References: <248568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248568/commits/65496bbff4b47f9c8439261a02d23050022a5c7f
X-GitHub-Login: arunabh98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid logs like this:

```
nghttpx-start[844]: /usr/bin/env: ‘python’: No such file or directory
nghttpx-start[842]: 2023-01-12T02:01:51.382Z 839 839 91150668 WARN (shrpx_connection_handler.cc:613) ocsp query command for /etc/awake/sslkeys/server.crt failed: error=0, rstatus=0x7f00, status=127
```

Or this:
```
nghttpx-start[904]: failed to invoke ['openssl', 'version']:[Errno 2] No such file or directory: 'openssl'
```

It seems necessary in the ocsp script and would benefit from
`patchShebangs` in the nghttp2 derivation itself, but I am hesitant to
add python as a buildInput to such a fundamental package.
---
 nixos/modules/services/networking/nghttpx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/nghttpx/default.nix b/nixos/modules/services/networking/nghttpx/default.nix
index a26a7e929ecb..1ac1dbd350c0 100644
--- a/nixos/modules/services/networking/nghttpx/default.nix
+++ b/nixos/modules/services/networking/nghttpx/default.nix
@@ -109,6 +109,7 @@ in
 
     systemd.services = {
       nghttpx = {
+        path = [ pkgs.python3 pkgs.openssl.bin ];
         wantedBy = [ "multi-user.target" ];
         after    = [ "network.target" ];
         script   = ''
