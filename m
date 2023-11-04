From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blackbox-terminal: support sixel
Date: Sat, 04 Nov 2023 19:58:48 +0000
Message-ID: <248682.rc1382451074@nixpkgs.nixlore.dev>
In-Reply-To: <248682.rc1381353208@nixpkgs.nixlore.dev>
References: <248682@nixpkgs.nixlore.dev> <248682.rc1381353208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248682#discussion_r1382451074
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -62,7 +63,17 @@ stdenv.mkDerivation rec {
>    ];
>    buildInputs = [
>      gtk4
> -    vte-gtk4
> +    (vte-gtk4.overrideAttrs (old: {

different meaning, nixpkgs currently has vte version 0.72.2 and this PR is adding version 3c8f66be867a which is development branch of 0.73.0

```
git diff 3c8f66be867aca6656e4109ce880b6ea7431b895..0.72.2 | wc -l
8690
```


what this means, its fairly easy to make change to vte derivation and break blackboxe-terminal version of vte, eg patches that apply cleanly to vte 0.72.2 but not 0.73.0 branch.

this is essentially equivalent to maintaining two versions of vte in nixpkgs.

my advise is to wait until 0.74 lands https://github.com/NixOS/nixpkgs/pull/247766
