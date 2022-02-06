From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pitch-black: init at unstable-2019-07-23
Date: Sun, 06 Feb 2022 23:52:05 +0000
Message-ID: <156622.rc800251258@nixpkgs.nixlore.dev>
In-Reply-To: <156622.patch.bfd390de10c5@nixpkgs.nixlore.dev>
References: <156622@nixpkgs.nixlore.dev> <156622.patch.bfd390de10c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156622#discussion_r800251258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pitch-black/default.nix b/pkgs/data/themes/pitch-black/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  dontBuild = true;
> +  installPhase = ''
> +    rm LICENSE README.md
> +    mkdir -p $out/share
> +    mv GTK $out/share/themes
> +    mv * $out/share
> +  '';
> +

```suggestion
  version = "unstable-2019-07-23";

  src = fetchFromGitHub {
    repo = pname;
    owner = "freefreeno";
    rev = "d8039341419aef1157c030bf3d9237bd926e0b95";
    hash = "sha256-Rn3ZMBD6srIkYFNN3HT5JFP46Akodmeqz5tbV2/2ZDA=";
  };

  dontBuild = true;

  installPhase = ''
    rm LICENSE README.md
    mkdir -p $out/share
    mv GTK $out/share/themes
    mv * $out/share
  '';
```
