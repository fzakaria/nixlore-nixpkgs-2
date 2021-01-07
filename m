From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bupstash: init at 0.6.4
Date: Thu, 07 Jan 2021 12:19:24 +0000
Message-ID: <108638.rc553293842@nixpkgs.nixlore.dev>
In-Reply-To: <108638.rc553272593@nixpkgs.nixlore.dev>
References: <108638@nixpkgs.nixlore.dev> <108638.rc553272593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108638#discussion_r553293842
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bupstash/default.nix b/pkgs/tools/backup/bupstash/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cargoSha256 = "17cdi93q71wsqqfkpz6mxcaqqhqclsbns0g1r9mni39nikw7amv1";
> +
> +  nativeBuildInputs = [ ronn pkg-config installShellFiles];
> +  buildInputs = [ libsodium ];
> +
> +  postBuild = ''
> +    export RUBYOPT="-KU -E utf-8:utf-8"

Yeah, if its not set ronn assumes a different character encoding which fails.
