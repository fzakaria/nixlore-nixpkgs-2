From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] filen-desktop: init at 2.0.22
Date: Sun, 16 Jul 2023 11:53:47 +0000
Message-ID: <243693.rc1264669390@nixpkgs.nixlore.dev>
In-Reply-To: <243693.patch.3b4e3ca5de55@nixpkgs.nixlore.dev>
References: <243693@nixpkgs.nixlore.dev> <243693.patch.3b4e3ca5de55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243693#discussion_r1264669390
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/filen-desktop/default.nix b/pkgs/applications/misc/filen-desktop/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +      url = "https://cdn.filen.io/desktop/release/v${version}/filen_arm64.AppImage";
> +      hash = "sha256-30YR2pu0c3iJiS3+bvFLpV+pCRRL1VNr8IP3DLVrAnE=";
> +    };
> +    aarch64-darwin = {
> +      url = "https://cdn.filen.io/desktop/release/v${version}/filen_arm64.dmg";
> +      hash = "sha256-3tyotK1tedgx3VlmBCJ1wz0JP8koIOgnIP7pM2XJe+g=";
> +    };
> +  }.${stdenv.system} or (throw "${pname}-${version}: ${stdenv.system} is unsupported.");

```suggestion
  }.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}.");
```
