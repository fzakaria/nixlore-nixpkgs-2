From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.10
Date: Sat, 19 Feb 2022 14:09:30 +0000
Message-ID: <160548.rc810495054@nixpkgs.nixlore.dev>
In-Reply-To: <160548.patch.5a0d4f26b98b@nixpkgs.nixlore.dev>
References: <160548@nixpkgs.nixlore.dev> <160548.patch.5a0d4f26b98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160548#discussion_r810495054
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tuntox/default.nix b/pkgs/tools/networking/tuntox/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "sha256-c/0OxUH8iw8nRuVg4Fszf6Z/JiEV+m0B2ofzy81uFu8=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ cscope gcc git libopus libtoxcore libsodium libevent libvpx python3 ];

`cscope gcc git` should be in `nativeBuildInputs` for the sake of cross-compiliation. Are you sure you need to explicitly include GCC?
