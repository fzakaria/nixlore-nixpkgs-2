From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Sun, 30 Oct 2022 16:17:28 +0000
Message-ID: <196290.rc1008890489@nixpkgs.nixlore.dev>
In-Reply-To: <196290.rc1006137136@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.rc1006137136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1008890489
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/6.nix b/pkgs/applications/audio/ardour/6.nix
> @@ -0,0 +1,190 @@
> [...]
> +  version = "6.9";
> +
> +  # don't fetch releases from the GitHub mirror, they are broken
> +  src = fetchgit {
> +    url = "git://git.ardour.org/ardour/ardour.git";
> +    rev = version;
> +    sha256 = "0vlcbd70y0an881zv87kc3akmaiz4w7whsy3yaiiqqjww35jg1mm";
> +  };

Apparently the ardour repo block downloading github-style release tarballs: https://tracker.ardour.org/view.php?id=7328

which the `fetchFromGitea` wrapper relies on:

https://github.com/NixOS/nixpkgs/blob/915fd63594ffc701f6f30b3af4767338fc666e61/pkgs/build-support/fetchgitea/default.nix#L1-L7

https://github.com/NixOS/nixpkgs/blob/915fd63594ffc701f6f30b3af4767338fc666e61/pkgs/build-support/fetchgithub/default.nix#L53

Thus using `fetchFromGitea` results in an empty archive. I'll add a comment above the `fetchgit` call explaining this.

Edit: actually, I suppose that's what the "don't fetch releases from the GitHub mirror, they are broken" comment was referring to. I'll clarify instead.
