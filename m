From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 20 Apr 2022 05:52:55 +0000
Message-ID: <165484.rc853749593@nixpkgs.nixlore.dev>
In-Reply-To: <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev> <165484.patch.8fe808d10a12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#discussion_r853749593
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    owner = "devitocodes";
> +    repo = "devito";
> +    rev = "v${version}";
> +    sha256 = "sha256-1yPKaVtxjeoANCUAqJYZndi9C/1BVVg5vuNNAb19zvs=";
> +  };
> +
> +  postPatch = ''
> +    # Small fix to avoid runtime errors (PR number 1850)

Add url here: https://github.com/devitocodes/devito/pull/1850

And rather than doing this, use fetchpatch:

```
# add fetchpatch to inputs at top
...
patches = [
  # add pr url here
  (fetchpatch {
    url = "https://github.com/devitocodes/devito/commit/b46a51dfdc67e511dcd2fb3eecc4cb8f5aa9afc2.patch";
    hash = "";
  })
]
