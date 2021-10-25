From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.CompressRawLzma: init at 2.101
Date: Mon, 25 Oct 2021 16:29:31 +0000
Message-ID: <142679.rc735769402@nixpkgs.nixlore.dev>
In-Reply-To: <142679.rc735263624@nixpkgs.nixlore.dev>
References: <142679@nixpkgs.nixlore.dev> <142679.rc735263624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142679#discussion_r735769402
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -3518,6 +3518,26 @@ let
> [...]
> +      sha256 = "bb267fd31981eda11f444038f8a0fca4b94a51ae61b2db71246abf6a4d322a36";
> +    };
> +    preConfigure = ''
> +      cat > config.in <<EOF
> +        INCLUDE      = ${pkgs.xz.dev}/include
> +        LIB          = ${pkgs.xz.out}/lib
> +      EOF
> +    '';

> We'll want an additional dep on `xz` as well:

It was implicitly picked up by Nix (other `perlPackages` rely on the same construct). I guess it's better to be explicit though - fixed!

> Though maybe you can also check with just setting `buildInputs` first (without `preConfigure`) and see if this picks up the dep without patching?

Tried, unfortunately doesn't work.
