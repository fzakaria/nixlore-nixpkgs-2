From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:29:30 +0000
Message-ID: <254359.rc1320733020@nixpkgs.nixlore.dev>
In-Reply-To: <254359.rc1320730892@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev> <254359.rc1320730892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#discussion_r1320733020
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/howdy/default.nix b/pkgs/tools/system/howdy/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ dpkg makeWrapper python3 installShellFiles ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    dpkg -x $src $out

I wonder if an equivalent can be done in `postInstall`, without explicitly defining `unpackPhase` or calling `dpkg -x`. I'll have a look when I get home.
