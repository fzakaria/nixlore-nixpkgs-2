From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] photoprism: init at 220302-0059f429
Date: Tue, 07 Jun 2022 23:56:51 +0000
Message-ID: <170953.rc891797424@nixpkgs.nixlore.dev>
In-Reply-To: <170953.rc891775958@nixpkgs.nixlore.dev>
References: <170953@nixpkgs.nixlore.dev> <170953.rc891775958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170953#discussion_r891797424
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoprism/backend.nix b/pkgs/servers/photoprism/backend.nix
> @@ -0,0 +1,25 @@
> [...]
> +  subPackages = [ "cmd/photoprism" ];
> +
> +  # https://github.com/mattn/go-sqlite3/issues/822
> +  CGO_CFLAGS = "-Wno-return-local-addr";
> +
> +  # https://github.com/tensorflow/tensorflow/issues/43847
> +  CGO_LDFLAGS = "-fuse-ld=gold";
> +}

~Do we really need `meta`s for derivations that only exists as inputs to another?~

Yeah we do
