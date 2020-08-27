From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimg: init at 0.3.0
Date: Thu, 27 Aug 2020 05:57:33 +0000
Message-ID: <95890.rc478156647@nixpkgs.nixlore.dev>
In-Reply-To: <95890.rc478149953@nixpkgs.nixlore.dev>
References: <95890@nixpkgs.nixlore.dev> <95890.rc478149953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95890#discussion_r478156647
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/kimg/default.nix b/pkgs/development/tools/misc/kimg/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "KnightOS";
> +    repo = "kimg";
> +    rev = version;
> +    sha256 = "00gj420m0jvhgm8kkslw8r69nl7r73bxrh6gqs2mx16ymcpkanpk";
> +  };
> +
> +  nativeBuildInputs = [ cmake asciidoc pkgconfig imagemagick7Big ];

Scratch that. I misremember, has been a week since I looked at the derivation. It does use `imagemagick` in the actual program, so this should indeed be in `buildInputs`.
