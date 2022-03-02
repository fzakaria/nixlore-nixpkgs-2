From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sanctity: init at 1.2.1
Date: Wed, 02 Mar 2022 14:24:31 +0000
Message-ID: <162007.rc817739871@nixpkgs.nixlore.dev>
In-Reply-To: <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
References: <162007@nixpkgs.nixlore.dev> <162007.patch.53e39c44a709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162007#discussion_r817739871
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sanctity/default.nix b/pkgs/tools/misc/sanctity/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  pname = "sanctity";
> +  version = "0.7.3";
> +
> +  src = fetchGit {
> +    url = "https://codeberg.org/papojari/sanctity.git";
> +    ref = "refs/tags/v0.7.3";
> +    rev = "5af70fca350b24b03ad8e0eadc48eb0afd96cc5a";
> +  };

```suggestion
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "papojari";
    repo = pname;
    rev = "v${version}";
    sha256 = "sha256-1bgk4HxWdefhNFeEQrg9Jvj3aMvzFfIJl+eYK/AgX5g=";
  };
```
The detail is https://github.com/NixOS/nixpkgs/pull/162007#discussion_r815430691
