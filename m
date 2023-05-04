From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 4.8.0
Date: Thu, 04 May 2023 14:08:05 +0000
Message-ID: <229529.rc1185075530@nixpkgs.nixlore.dev>
In-Reply-To: <229529.patch.f62d933ea5fb@nixpkgs.nixlore.dev>
References: <229529@nixpkgs.nixlore.dev> <229529.patch.f62d933ea5fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229529#discussion_r1185075530
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/rivalcfg/default.nix b/pkgs/misc/rivalcfg/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "flozz";
> +    repo = "rivalcfg";
> +    rev = "v${version}";
> +    sha256 = "sha256-fCl+XY+R+QF7jWLkqii4v0sbXr7xoX3A3upm+XoBAms=";
> +  };
> +
> +  propagatedBuildInputs = [ hidapi setuptools ];

Less unacceptable:
```suggestion
  propagatedBuildInputs = with python3Packages; [ hidapi setuptools ];
```
