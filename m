From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] staticjinja: enable tests; lift to top level
Date: Mon, 23 Nov 2020 09:58:08 +0000
Message-ID: <104401.rc528584198@nixpkgs.nixlore.dev>
In-Reply-To: <104401.patch.47ae218d9e88@nixpkgs.nixlore.dev>
References: <104401@nixpkgs.nixlore.dev> <104401.patch.47ae218d9e88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104401#discussion_r528584198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/staticjinja/default.nix b/pkgs/development/python-modules/staticjinja/default.nix
> @@ -1,24 +1,43 @@
> [...]
> +  disabled = isPy27; # 0.4.0 drops python2 support
> +
> +  # For some reason, in pypi the tests get disabled when using
> +  # PY_IGNORE_IMPORTMISMATCH, so we just fetch from GitHub
> +  src = fetchFromGitHub {
> +    owner = "staticjinja";
> +    repo = pname;
> +    rev = "0.4.0";

```suggestion
    rev = version;
```
