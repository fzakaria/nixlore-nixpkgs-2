From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cakelisp: init at 0.1.0
Date: Wed, 23 Dec 2020 07:12:19 +0000
Message-ID: <107439.rc547739508@nixpkgs.nixlore.dev>
In-Reply-To: <107439.rc547737028@nixpkgs.nixlore.dev>
References: <107439@nixpkgs.nixlore.dev> <107439.rc547737028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107439#discussion_r547739508
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cakelisp/default.nix b/pkgs/development/compilers/cakelisp/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ jam ];
> +
> +  buildInputs = [ clang ];
> +
> +  postPatch = ''
> +    substituteInPlace src/Logging.hpp --replace 'log;' 'gLog;'

Not at the moment, it appears that this substitution is needed to fix the symbol conflict on darwin (where it conflicts with `math.h`'s `log`).
