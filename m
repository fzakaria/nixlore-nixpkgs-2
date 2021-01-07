From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bupstash: init at 0.6.4
Date: Thu, 07 Jan 2021 09:58:29 +0000
Message-ID: <108638.rc553225359@nixpkgs.nixlore.dev>
In-Reply-To: <108638.patch.0380ee437b95@nixpkgs.nixlore.dev>
References: <108638@nixpkgs.nixlore.dev> <108638.patch.0380ee437b95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108638#discussion_r553225359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bupstash/default.nix b/pkgs/tools/backup/bupstash/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildPhase = ''
> +    export RUBYOPT="-KU -E utf-8:utf-8"
> +    ronn doc/man/*.md
> +    cargo build --offline --release
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out"/{bin,share/man}

Please use installManPage.
