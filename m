From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ducc0: init at 0.23.0
Date: Thu, 12 May 2022 13:36:00 +0000
Message-ID: <172545.rc871390484@nixpkgs.nixlore.dev>
In-Reply-To: <172545.rc871109678@nixpkgs.nixlore.dev>
References: <172545@nixpkgs.nixlore.dev> <172545.rc871109678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172545#discussion_r871390484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ducc0/default.nix b/pkgs/development/python-modules/ducc0/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.mpcdf.mpg.de";
> +    owner = "mtr";
> +    repo = "ducc";
> +    rev = "ducc0_" + builtins.replaceStrings ["."] ["_"] version;

```suggestion
    rev = "ducc0_${lib.replaceStrings ["."] ["_"] version}";
```
