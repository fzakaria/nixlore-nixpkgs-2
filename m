From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Tue, 27 Sep 2022 14:57:14 +0000
Message-ID: <177272.rc981358796@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r981358796
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -113,26 +113,63 @@ let
> [...]
> +              builtins.length
> +            ];
> +            hasStarDot = lib.hasPrefix "*." val;
> +            hasDotStar = lib.hasSuffix ".*" val;
> +          in
> +            numDots == 1
> +            && numStars <= 2
> +            && (numStars == 1 -> (hasStarDot || hasDotStar || val == "*"))

```suggestion
            && (numStars == 1 -> (hasStarDot || hasDotStar))
```
The rest of the logic in this PR does not allow `"*"` as a pattern.
