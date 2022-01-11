From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Tue, 11 Jan 2022 14:11:48 +0000
Message-ID: <153540.rc782182649@nixpkgs.nixlore.dev>
In-Reply-To: <153540.r849233090@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev> <153540.r849233090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#discussion_r782182649
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/novnc/default.nix b/pkgs/data/misc/novnc/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "novnc";
> +    repo = "noVNC";
> +    rev = "v${version}";
> +    sha256 = "sha256-Z+bks7kcwj+Z3uf/t0u25DnGOM60QhSH6uuoIi59jqU=";
> +  };
> +

This package comes with no configure or build scripts; so, include the lines below.

```suggestion

  dontConfigure = true;
  dontBuild = true;

```
