From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: hack to avoid referencing bootstrap tools
Date: Fri, 03 Jun 2022 09:03:20 +0000
Message-ID: <175785.rc888764085@nixpkgs.nixlore.dev>
In-Reply-To: <175785@nixpkgs.nixlore.dev>
References: <175785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175785#discussion_r888764085
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libidn2/hack.nix b/pkgs/development/libraries/libidn2/hack.nix
> @@ -0,0 +1,32 @@
> [...]
> +runCommandLocal
> +  "${libidn2.pname}-${libidn2.version}"
> +  {
> +    outputs = [ "bin" "dev" "out" ];
> +    buildInputs = [ patchelf ];
> +
> +    passthru = {
> +      inherit (libidn2) out info devdoc; # no need to touch these store paths

This leads to unexpected results when requesting libidn2 from the CLI, which generally works with `drvPath` and its libstore-level outputs, rather than the outputs attribute. I'm proposing to redefine "package" in Nix here https://github.com/NixOS/nix/issues/6507.
