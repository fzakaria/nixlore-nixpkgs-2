From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] howdy: init at 2.6.1
Date: Sun, 10 Sep 2023 09:26:46 +0000
Message-ID: <254359.rc1320732506@nixpkgs.nixlore.dev>
In-Reply-To: <254359.rc1320730892@nixpkgs.nixlore.dev>
References: <254359@nixpkgs.nixlore.dev> <254359.rc1320730892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254359#discussion_r1320732506
X-GitHub-Login: kashw2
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

now explicitly calling `unpackPhase` in https://github.com/NixOS/nixpkgs/pull/254359/commits/950df87dbb3f3e04873be8ca7109f7d40fd037c7
