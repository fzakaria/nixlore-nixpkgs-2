From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liberation-circuit: init at 1.3
Date: Fri, 13 Aug 2021 09:09:04 +0000
Message-ID: <133619.rc688364352@nixpkgs.nixlore.dev>
In-Reply-To: <133619.patch.005f28eca8a7@nixpkgs.nixlore.dev>
References: <133619@nixpkgs.nixlore.dev> <133619.patch.005f28eca8a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133619#discussion_r688364352
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/liberation-circuit/default.nix b/pkgs/games/liberation-circuit/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  };
> +
> +  patches = [
> +    # Linux packaging assets
> +    (fetchurl {
> +      url = "https://patch-diff.githubusercontent.com/raw/linleyh/liberation-circuit/pull/44.patch";
> +      sha256 = "0rvbfvnp3m2yj0mi3g2v2nyrdjj9xr0bzwd8bz20bg2shd4vnj85";
> +    })

Fetching GitHub Pull Requests should be avoided because they are not immutable and can change e.g. on a force push. This would invalidate the hash and break the build. Since this PR was already merged the merge commit can be fetched instead.

```suggestion
    (fetchurl {
      url = "https://github.com/linleyh/liberation-circuit/commit/72c1f6f4100bd227540aca14a535e7f4ebdeb851.patch";
      sha256 = "0sad1z1lls0hanv88g1q6x5qr4s8f5p42s8j8v55bmwsdc0s5qys";
    })
```
