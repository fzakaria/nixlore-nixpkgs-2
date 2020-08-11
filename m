From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broot: disable (impure) br shell function nag, install bash/zsh/fish files for the br function
Date: Tue, 11 Aug 2020 19:12:34 +0000
Message-ID: <95209.rc468806428@nixpkgs.nixlore.dev>
In-Reply-To: <95209.patch.8770c229e4f6@nixpkgs.nixlore.dev>
References: <95209@nixpkgs.nixlore.dev> <95209.patch.8770c229e4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95209#discussion_r468806428
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/broot/default.nix b/pkgs/tools/misc/broot/default.nix
> @@ -27,6 +35,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    # Do not nag users about installing shell integration, since
> +    # it is impure.
> +    wrapProgram $out/bin/broot \
> +      --set BR_INSTALL no
> +
> +    # Install shell function for bash.
> +    $out/bin/broot --print-shell-function bash > br.bash
> +    install -Dm0555 br.bash $out/etc/profile.d/br.sh

This needs to be sourced, not executed.

Also it looks like the function implementation uses bashisms, so we should retain the `.bash` suffix so as to not make anyone think it's POSIX-compliant sh (it uses the `function` keyword and `$(<file)`).
```suggestion
    install -Dm0444 -t $out/etc/profile.d br.bash
```
