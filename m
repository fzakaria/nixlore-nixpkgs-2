From: "aaschmid" <aaschmid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colima: embed version and git revision
Date: Sun, 22 May 2022 09:39:13 +0000
Message-ID: <173914.rc878830986@nixpkgs.nixlore.dev>
In-Reply-To: <173914.rc878830762@nixpkgs.nixlore.dev>
References: <173914@nixpkgs.nixlore.dev> <173914.rc878830762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173914#discussion_r878830986
X-GitHub-Login: aaschmid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -14,13 +14,25 @@ buildGoModule rec {
>      owner = "abiosoft";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-g7q2DmtyArtW7Ii2XF5umXQ0+BlCSa1Q7VNNuIuX65k=";
> +    sha256 = "sha256-KYW3gxf21aWnuRHkysOjArzMSNH3m3XDoi6Sic3N+Po=";
> +
> +    # We need the git revision
> +    leaveDotGit = true;

An alternative might be receiving the tag via GitHubs api, see https://docs.github.com/en/rest/git/refs. However, this would also need to maintain multiple hashes...

Would result in something like:
```
  git-commit-file = fetchurl {
    url = "https://api.github.com/repos/${owner}/${pname}/git/refs/tags/v${version}";
    hash = "sha256-ViNgYh+EInUVNFL8Tf0Xsuc4FyTGuL7vq983NHeVZJ0=";
  };

  git-commit = (builtins.fromJSON (builtins.readFile git-commit-file)).object.sha;
```
