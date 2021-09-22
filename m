From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: init at 1.0.0
Date: Wed, 22 Sep 2021 21:50:36 +0000
Message-ID: <138859.rc714336462@nixpkgs.nixlore.dev>
In-Reply-To: <138859.patch.d06d273721d3@nixpkgs.nixlore.dev>
References: <138859@nixpkgs.nixlore.dev> <138859.patch.d06d273721d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138859#discussion_r714336462
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  # equal to vst-sdk in ../oxefmsynth/default.nix
> +  vst-sdk = stdenv.mkDerivation rec {
> +    name = "vstsdk3610_11_06_2018_build_37";
> +    src = fetchzip {
> +      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
> +      sha256 = "0da16iwac590wphz2sm5afrfj42jrsnkr1bxcy93lj7a369ildkj";
> +    };
> +    installPhase = "cp -r . $out";

```suggestion
    installPhase = ''
      cp -r . $out
    '';
```
