From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:21:11 +0000
Message-ID: <254359.rc1320730892@nixpkgs.nixlore.dev>
In-Reply-To: <254359@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#discussion_r1320730892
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

Hasn't the default `unpackPhase` already unpacked the source file?
