From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: hack to avoid referencing bootstrap tools
Date: Fri, 03 Jun 2022 09:28:47 +0000
Message-ID: <175785.rc888782784@nixpkgs.nixlore.dev>
In-Reply-To: <175785.rc888764085@nixpkgs.nixlore.dev>
References: <175785@nixpkgs.nixlore.dev> <175785.rc888764085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175785#discussion_r888782784
X-GitHub-Login: vcunat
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

`libidn2.all` is a bit confusing, though I don't think it has so much usage.  I also tried to make that not too bad... so you're missing `info` and `devdoc`, and `out` only differs by adding a symlink layer.
