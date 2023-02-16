From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: init at 0.7.84
Date: Thu, 16 Feb 2023 14:12:39 +0000
Message-ID: <216528.rc1108529389@nixpkgs.nixlore.dev>
In-Reply-To: <216528.rc1108224875@nixpkgs.nixlore.dev>
References: <216528@nixpkgs.nixlore.dev> <216528.rc1108224875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216528#discussion_r1108529389
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    exec = "xemu";
> +    icon = "xemu";
> +  })] ;
> +
> +  preConfigure = let
> +    branch = "master";
> +    commit = "d8fa50e524c22f85ecb2e43108fd6a5501744351";
> +  in ''

Ideally the upstream should generate this files (at least for tagged releases) instead of forcing downstream packagers to run such hack.

> Good versioning feature. I wonder if this should be moved somewhere to top...  by pname + version.

It is better to send the variables near the scope they are effectively employed.
