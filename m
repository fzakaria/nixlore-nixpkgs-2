From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Wed, 14 Jun 2023 11:52:57 +0000
Message-ID: <237151.rc1229474176@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1229474176
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  name = "djgpp";
> +  version = s.gccVersion;
> +  src = s.src;
> +
> +  # i686 patches from https://github.com/andrewwutw/build-djgpp/issues/45#issuecomment-1484010755
> +  # The build script unpacks some files so we can't patch ahead of time, instead patch the script
> +  # to patch after it extracts
> +  patchPhase = ''

Don't forget `runHook`s
