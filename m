From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.johnnycanencrypt: 0.6.0 -> 0.11.0
Date: Sun, 20 Nov 2022 19:43:14 +0000
Message-ID: <202011.rc1027342284@nixpkgs.nixlore.dev>
In-Reply-To: <202011.patch.405187ba4197@nixpkgs.nixlore.dev>
References: <202011@nixpkgs.nixlore.dev> <202011.patch.405187ba4197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202011#discussion_r1027342284
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tumpa/default.nix b/pkgs/applications/misc/tumpa/default.nix
> @@ -1,17 +1,12 @@
> [...]
> -, pythonOlder
>  , wrapQtAppsHook
>  }:
>  
> -buildPythonPackage rec {
> +python3.pkgs.buildPythonApplication rec {
>    pname = "tumpa";
>    version = "0.1.2";

This version AFAIK does not work with newer versions of `johnnycanencryt`, we can mark it broken and unbreak it, when https://github.com/kushaldas/tumpa/milestone/2 is completed.

Till then, `Generate -> Generate key` throws this error:
```
The key(s) not found in the keystore.
Traceback (most recent call last):
  File "/nix/store/k18rc9b6pg28xx2phdmr759jjisi248m-tumpa-0.1.2/lib/python3.10/site-packages/tumpasrc/__init__.py", line 480, in generate
    newk = self.ks.create_newkey(
AttributeError: 'KeyStore' object has no attribute 'create_newkey'. Did you mean: 'create_key'?
```
