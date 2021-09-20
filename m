From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lighthouse: initial lighthouse ethereum service
Date: Mon, 20 Sep 2021 12:32:50 +0000
Message-ID: <128984.rc712122420@nixpkgs.nixlore.dev>
In-Reply-To: <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
References: <128984@nixpkgs.nixlore.dev> <128984.patch.75a850f80a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128984#discussion_r712122420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lighthouse/default.nix b/pkgs/applications/blockchains/lighthouse/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "13pacp39splz6glinz0fy58fb0lsbqp54ndb2d4w9xb716yr1vnk";
> +  };
> +
> +  # Patch version check to not rely on git
> +  postPatch = ''
> +    substituteInPlace common/lighthouse_version/src/lib.rs --replace 'fallback = "unknown"' 'fallback = "Lighthouse/v${version}"'
> +    substituteInPlace common/lighthouse_version/src/lib.rs --replace 'r"^Lighthouse/v[0-9]+\.[0-9]+\.[0-9]+(-rc.[0-9])?-[[:xdigit:]]{7}\+?$"' 'r"^Lighthouse/v[0-9]+\.[0-9]+\.[0-9]+(-rc.[0-9])?$"'

```suggestion
    substituteInPlace common/lighthouse_version/src/lib.rs \
      --replace 'fallback = "unknown"' 'fallback = "Lighthouse/v${version}"' \
      --replace 'r"^Lighthouse/v[0-9]+\.[0-9]+\.[0-9]+(-rc.[0-9])?-[[:xdigit:]]{7}\+?$"' 'r"^Lighthouse/v[0-9]+\.[0-9]+\.[0-9]+(-rc.[0-9])?$"'
```
