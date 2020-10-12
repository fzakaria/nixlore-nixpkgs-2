From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugtrain: init at v0.4.1
Date: Mon, 12 Oct 2020 16:44:43 +0000
Message-ID: <100333.rc503414927@nixpkgs.nixlore.dev>
In-Reply-To: <100333.patch.9de5bf446a55@nixpkgs.nixlore.dev>
References: <100333@nixpkgs.nixlore.dev> <100333.patch.9de5bf446a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100333#discussion_r503414927
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ugtrain/default.nix b/pkgs/tools/misc/ugtrain/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "ugtrain";
> +    repo   = "ugtrain";
> +    rev    = "v${version}";
> +    sha256 = "0pw9lm8y83mda7x39874ax2147818h1wcibi83pd2x4rp1hjbkkn";
> +  };
> +
> +  nativeBuildInputs = [ autoconf automake libtool scanmem ];

Use `autoreconfHook`, instead of both `autoconf` and `automake` (and I think `libtool` as well).
