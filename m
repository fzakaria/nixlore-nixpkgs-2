From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Mon, 08 Nov 2021 16:52:19 +0000
Message-ID: <142708.rc744913368@nixpkgs.nixlore.dev>
In-Reply-To: <142708.rc739656986@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.rc739656986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r744913368
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  format = "pyproject";
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-IFsbWx5lblKsnEibVihM6ZPRoydXC+JM1gdZEUUTKxw=";
> +  };
> +
> +  strictDeps = false;

So I've found #56943 which recommends setting `gobject-introspection` on both `nativeBuildInputs` and `buildInputs`. Honestly, I feel this is too hacky and ugly (specifically because it will need a comment specifying why this is applied), but as this avoids using the `strictDeps` and considers the usage of `pango`, then I will just skip my attention from that until the issue gets solved.
