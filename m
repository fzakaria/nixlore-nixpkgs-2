From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: 2.5.0 -> 2.6.0
Date: Wed, 01 Feb 2023 14:38:50 +0000
Message-ID: <213968.c1412167216@nixpkgs.nixlore.dev>
In-Reply-To: <213968@nixpkgs.nixlore.dev>
References: <213968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213968#issuecomment-1412167216
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: 

```
[yuka@yuyu:~/proj/nixpkgs]$ git rev-parse HEAD
1abdf48ab4ee6a4cf7044fbc501ff5221af9c359
[yuka@yuyu:~/proj/nixpkgs]$ git diff
diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
index 6811e60eba5..d0bf31f3bb7 100644
--- a/pkgs/os-specific/linux/cryptsetup/default.nix
+++ b/pkgs/os-specific/linux/cryptsetup/default.nix
@@ -53,10 +53,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals rebuildMan [ asciidoctor ];
   buildInputs = [ lvm2 json_c openssl libuuid popt ];
 
-  # The test [7] header backup in compat-test fails with a mysterious
-  # "out of memory" error, even though tons of memory is available.
-  # Issue filed upstream: https://gitlab.com/cryptsetup/cryptsetup/-/issues/763
-  doCheck = !stdenv.hostPlatform.isMusl;
+  doCheck = true;
 
   passthru = {
     tests = {

[yuka@yuyu:~/proj/nixpkgs]$ nix-build -A pkgsMusl.cryptsetup
/nix/store/ly1y04vawlkrfpf107ahy7rb3apq0hns-cryptsetup-2.6.0-bin

[yuka@yuyu:~/proj/nixpkgs]$
