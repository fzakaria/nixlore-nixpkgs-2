From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:38:50 +0000
Message-ID: <173678.rc887812562@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.a2e5553b194c@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.a2e5553b194c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887812562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/hg.nix b/pkgs/applications/version-management/sourcehut/hg.nix
> @@ -1,21 +1,41 @@
> [...]
> +  '';
> +
> +  hgsrht-api = buildGoModule ({
> +    inherit src version;
> +    pname = "hgsrht-api";
> +    modRoot = "api";
> +    vendorSha256 = "sha256-W7A22qSIgJgcfS7xYNrmbYKaZBXbDtPilM9I6DxmTeU=";
> +  } // import ./fix-gqlgen-trimpath.nix {inherit unzip;});

```suggestion
  } // import ./fix-gqlgen-trimpath.nix { inherit unzip; });
```
