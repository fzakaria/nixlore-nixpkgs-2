From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redux: init at 1.2.2
Date: Mon, 31 Jan 2022 20:06:22 +0000
Message-ID: <156733.rc796023310@nixpkgs.nixlore.dev>
In-Reply-To: <156733.patch.d4e5a11c50b1@nixpkgs.nixlore.dev>
References: <156733@nixpkgs.nixlore.dev> <156733.patch.d4e5a11c50b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156733#discussion_r796023310
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/redux/default.nix b/pkgs/applications/audio/redux/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src =
> +    if stdenv.hostPlatform.system == "x86_64-linux" then
> +      if releasePath != null then releasePath else
> +      fetchurl {
> +        url = "https://files.renoise.com/demo/Renoise_Redux_${lib.replaceStrings ["."] ["_"] version}_Demo_Linux.tar.gz";
> +        sha256 = "0zbwsg7nh9x3q29jv2kpqb3vwi0ksdwybhb4m2qr95rxrpx1kxhm";
> +      }
> +    else throw "Platform is not supported. Use instalation native to your platform https://www.renoise.com/";

This won't ever run on non x64_64-linux, since the `meta.platforms` attribute is set:
```suggestion
  src = if releasePath != null then releasePath
    else fetchurl {
        url = "https://files.renoise.com/demo/Renoise_Redux_${lib.replaceStrings ["."] ["_"] version}_Demo_Linux.tar.gz";
        sha256 = "0zbwsg7nh9x3q29jv2kpqb3vwi0ksdwybhb4m2qr95rxrpx1kxhm";
    };
```
