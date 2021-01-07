From: "andrewchambers" <andrewchambers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bupstash: init at 0.6.4
Date: Thu, 07 Jan 2021 10:02:22 +0000
Message-ID: <108638.rc553227435@nixpkgs.nixlore.dev>
In-Reply-To: <108638.rc553225222@nixpkgs.nixlore.dev>
References: <108638@nixpkgs.nixlore.dev> <108638.rc553225222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108638#discussion_r553227435
X-GitHub-Login: andrewchambers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bupstash/default.nix b/pkgs/tools/backup/bupstash/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  buildInputs = [ rustc cargo ronn pkg-config libsodium ];
> +
> +  unpackPhase = ''
> +    tar -xf "$src"
> +  '';
> +
> +  buildPhase = ''
> +    export RUBYOPT="-KU -E utf-8:utf-8"

I am not sure the normal build phase understands --offline cargo builds

edit: ahh, I will use build rust package.
