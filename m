From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 13:50:31 +0000
Message-ID: <250349.rc1300141714@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300141714
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  pname = "svgelements";
> +  version = "1.9.6";
> +  format = "setuptools";
> +
> +  src = fetchFromGitHub {
> +    owner = "meerk40t";
> +    repo = "svgelements";
> +    rev = version;

```suggestion
    rev = "refs/tags/${version}";
```

Helps to avoid branch/tag confusion. Primarily an issue when doing mass-updates.
