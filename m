From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Sun, 27 Feb 2022 12:11:46 +0000
Message-ID: <162007.rc815430691@nixpkgs.nixlore.dev>
In-Reply-To: <162007.rc815398459@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.rc815398459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r815430691
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "sanctity";
> +  version = "0.7.3";
> +
> +  src = fetchGit {
> +    url = "https://codeberg.org/papojari/sanctity.git";
> +    ref = "refs/tags/v0.7.3";
> +  };

Also I have noticed that, fetching from codeberg.org has a common pattern to use `fetchFromGitea` . so insead of using `fetchgit` directly use below instead.

```nix
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "papojari";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-1bgk4HxWdefhNFeEQrg9Jvj3aMvzFfIJl+eYK/AgX5g=";
  };
```
