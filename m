From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Platform config improvements
Date: Sat, 28 Nov 2020 23:16:47 +0000
Message-ID: <105294.rc532117875@nixpkgs.nixlore.dev>
In-Reply-To: <105294.patch.9918ba2dbaf2@nixpkgs.nixlore.dev>
References: <105294@nixpkgs.nixlore.dev> <105294.patch.9918ba2dbaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105294#discussion_r532117875
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -469,17 +468,27 @@ rec {
> [...]
> +  select = platform:
> +    # x86
> +    /**/ if platform.isx86_32 then pc32
> +    else if platform.isx86_64 then pc64
> +
> +    # ARM
> +    else if platform.isAarch32 then let
> +      inherit ({ version = ""; } // platform.parsed.cpu) version;

```suggestion
      version = platform.parsed.cpu.version or "";
```

is more standard
