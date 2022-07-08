From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Submit/newm
Date: Fri, 08 Jul 2022 00:48:19 +0000
Message-ID: <153264.rc916375609@nixpkgs.nixlore.dev>
In-Reply-To: <153264.patch.df596ab630c6@nixpkgs.nixlore.dev>
References: <153264@nixpkgs.nixlore.dev> <153264.patch.df596ab630c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153264#discussion_r916375609
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywm/default.nix b/pkgs/development/python-modules/pywm/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  pname = "pywm";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "jbuchermn";
> +    repo = "pywm";
> +    fetchSubmodules = true;
> +    rev = "89f8de6";

If the source repo uses tags, bring the specific tag instead of a opaque hash string.

```suggestion
    rev = "v${version}";
```

If the source repo does not use tags, then why did you set the `version` above?
