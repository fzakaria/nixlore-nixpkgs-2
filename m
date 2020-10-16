From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghorg: init at 1.4.0
Date: Fri, 16 Oct 2020 20:39:57 +0000
Message-ID: <100350.rc506710476@nixpkgs.nixlore.dev>
In-Reply-To: <100350.rc503602476@nixpkgs.nixlore.dev>
References: <100350@nixpkgs.nixlore.dev> <100350.rc503602476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100350#discussion_r506710476
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/ghorg/default.nix b/pkgs/applications/version-management/git-and-tools/ghorg/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "gabrie30";
> +    repo = "ghorg";
> +    rev = "${version}";
> +    sha256 = "0diwndkckv6fga45j9zngizycn5m71r67cziv0zrx6c66ssbj49w";
> +  };
> +

When I add `vendorSha256`, I get:

```
building '/nix/store/6p534hgsv7095nbl2fid89k0p24kyzcs-ghorg-1.4.0-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/1jmi9xxkfh7xm2dxbngj28vbkjawh0s5-source
source root is source
patching sources
configuring
building
vendor folder exists, please set 'vendorSha256 = null;' in your expression
builder for '/nix/store/6p534hgsv7095nbl2fid89k0p24kyzcs-ghorg-1.4.0-go-modules.drv' failed with exit code 10
cannot build derivation '/nix/store/4bhw0ibmnm8lc8isdvihajv3na1va68d-ghorg-1.4.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4bhw0ibmnm8lc8isdvihajv3na1va68d-ghorg-1.4.0.drv' failed
```

so I'm guessing I have to file the package
1. with `vendorSha256` undefined OR
2. with `deleteVendor = true;` and `vendorSha256` defined.

I did option 2 for now as I filed option 1 before the merge was disqualified. It fails because of the tests for now as indicated in the snippet below:

```
running tests

Config File "conf" Not Found in "[/homeless-shelter/.config/ghorg]"
Could not find /homeless-shelter/.config/ghorg/conf.yaml file, add one by running the following

 $ mkdir -p /homeless-shelter/.config/ghorg
 $ curl https://raw.githubusercontent.com/gabrie30/ghorg/master/sample-conf.yaml > /homeless-shelter/.config/ghorg/conf.yaml

2020/10/16 20:36:17 Exiting due to improper configuration
FAIL    github.com/gabrie30/ghorg       0.003s
FAIL
builder for '/nix/store/kqiz6574kjjz5n0h6sllw37a91faags6-ghorg-1.4.0.drv' failed with exit code 1
```

I may have to define the `preBuild` attribute to set it all up for testing.

Any pointers to resolve this later when I have time to look at this again are appreciated. :pray:
