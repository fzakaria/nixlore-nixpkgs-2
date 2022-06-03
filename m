From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libidn2: hack to avoid referencing bootstrap tools
Date: Fri, 03 Jun 2022 10:15:01 +0000
Message-ID: <175785.rc888815992@nixpkgs.nixlore.dev>
In-Reply-To: <175785.rc888764085@nixpkgs.nixlore.dev>
References: <175785@nixpkgs.nixlore.dev> <175785.rc888764085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175785#discussion_r888815992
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

Oh I forgot to mention that stuff like `libidn2.info.bin` is also broken by such overrides, and I don't know a nice way of fixing that.  (But again, I think it's rarely used.)
