From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:36:21 +0000
Message-ID: <173678.rc887810797@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.d5f367782569@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.d5f367782569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887810797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
> @@ -1,40 +1,48 @@
> [...]
> -  buildWorker = src: buildGoModule {
> +  buildsrht-api = buildGoModule ({
>      inherit src version;
> -    pname = "builds-sr-ht-worker";
> +    pname = "buildsrht-api";
> +    modRoot = "api";
> +    vendorSha256 = "sha256-roTwqtg4Y846PNtLdRN/LV3Jd0LVElqjFy3DJcrwoaI=";
> +  } // import ./fix-gqlgen-trimpath.nix {inherit unzip;});

```suggestion
  } // import ./fix-gqlgen-trimpath.nix { inherit unzip; });
```
