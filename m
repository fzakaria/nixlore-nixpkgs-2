From: "magnouvean" <magnouvean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ferdium: init at 6.0.0-nightly.40
Date: Fri, 17 Jun 2022 11:11:52 +0000
Message-ID: <173582.rc900019554@nixpkgs.nixlore.dev>
In-Reply-To: <173582.rc899931063@nixpkgs.nixlore.dev>
References: <173582@nixpkgs.nixlore.dev> <173582.rc899931063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173582#discussion_r900019554
X-GitHub-Login: magnouvean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ferdium/default.nix b/pkgs/applications/networking/instant-messengers/ferdium/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +let
> +  mkFranzDerivation' = mkFranzDerivation.override {
> +    xdg-utils = buildEnv {
> +      name = "xdg-utils-for-ferdi";
> +      paths = [
> +        xdg-utils
> +        (lib.hiPrio (writeShellScriptBin "xdg-open" ''
> +          unset GDK_BACKEND

It doesn't seem to be in `mkFranzDerivation`. The binary seems to work fine with `GDK_BACKEND=wayland` and `GDK_BACKEND=x11` (which is what this variable should be) and runs fine in wayland. I'll just remove the whole `mkFranzDerivation'` and move to `mkFranzDerivation` it and if someone has any problem with it they can open an issue.
