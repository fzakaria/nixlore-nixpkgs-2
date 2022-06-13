From: "edrex" <edrex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Mon, 13 Jun 2022 05:08:59 +0000
Message-ID: <158793.rc895330753@nixpkgs.nixlore.dev>
In-Reply-To: <158793.r1003781726@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.r1003781726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r895330753
X-GitHub-Login: edrex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/keyd/default.nix b/pkgs/tools/inputmethods/keyd/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rvaiya";
> +    repo = "keyd";
> +    rev = "v${version}";
> +    sha256 = "sha256-YZSwXDrzly5OlNh8j+Y2/qYmGHXE5T3ZAvq7e45jVL0=";
> +  };
> +
> +  makeFlags = [ "DESTDIR=${placeholder "out"}" ];

Blanking PREFIX is actually necessary, since the Makefile [sets it](https://github.com/rvaiya/keyd/blob/master/Makefile#L3). Suggest reverting that removal.

```suggestion
  makeFlags = [ "DESTDIR=${placeholder "out"}" "PREFIX=" ];
```
