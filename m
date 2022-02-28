From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Mon, 28 Feb 2022 10:15:19 +0000
Message-ID: <137939.rc815748976@nixpkgs.nixlore.dev>
In-Reply-To: <137939.patch.1be4226669a5@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.patch.1be4226669a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r815748976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21435,6 +21436,20 @@ with pkgs;
> [...]
> +  mongodb-4_4 = callPackage ../servers/nosql/mongodb/v4_4.nix {
> +    sasl = cyrus_sasl;
> +    boost = boost177.override { enableShared = false; };
> +    inherit (darwin) cctools;
> +    inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
> +  };
> +
> +  mongodb-5_0 = callPackage ../servers/nosql/mongodb/v5_0.nix {

```suggestion
  mongodb-5_0 = callPackage ../servers/nosql/mongodb/5.0.nix {
```
