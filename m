From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Sat, 09 Jul 2022 14:07:51 +0000
Message-ID: <180299.rc917272126@nixpkgs.nixlore.dev>
In-Reply-To: <180299.rc917267769@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.rc917267769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r917272126
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  sourceRoot = ".";
> +  unpackCmd = "unzip bun-${dist.shortName}-${dist.arch}.zip";
> +  dontConfigure = true;
> +  dontBuild = true;
> +  nativeBuildInputs = if stdenvNoCC.isLinux then [ autoPatchelfHook ] else [];
> +  buildInputs = [ unzip openssl ];

Right. Adding strictDeps = true sounds good
