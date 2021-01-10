From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] driftnet: 1.1.5 -> 1.3.0
Date: Sun, 10 Jan 2021 12:58:41 +0000
Message-ID: <107870.rc554564090@nixpkgs.nixlore.dev>
In-Reply-To: <107870.patch.9e503d344364@nixpkgs.nixlore.dev>
References: <107870@nixpkgs.nixlore.dev> <107870.patch.9e503d344364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107870#discussion_r554564090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/driftnet/default.nix b/pkgs/tools/networking/driftnet/default.nix
> @@ -1,31 +1,62 @@
> [...]
> +
> +  # https://github.com/deiv/driftnet/pull/33
> +  # remove on version bump from 1.3.0
> +  patches = fetchpatch {
> +    name = "fix-darwin-build";
> +    url = "https://github.com/deiv/driftnet/pull/33/commits/bef5f3509ab5710161e9e21ea960a997eada534f.patch";
> +    sha256 = "1b7p9fkgp7dxv965l7q7y632s80h3nnrkaqnak2h0hakwv0i4pvm";
>    };

```suggestion
  patches = [(
    fetchpatch {
      name = "fix-darwin-build";
      url = "https://github.com/deiv/driftnet/pull/33/commits/bef5f3509ab5710161e9e21ea960a997eada534f.patch";
      sha256 = "1b7p9fkgp7dxv965l7q7y632s80h3nnrkaqnak2h0hakwv0i4pvm";
    )]
  };
```
