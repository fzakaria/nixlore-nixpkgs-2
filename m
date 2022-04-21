From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 21:30:01 +0000
Message-ID: <169618.rc855607992@nixpkgs.nixlore.dev>
In-Reply-To: <169618.rc855593764@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.rc855593764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855607992
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -2,64 +2,101 @@
> [...]
> +      tar -zxvf $src
> +
> +      mv etc $out
> +      mv usr/* $out
> +
> +      # Modernize socket path.
> +      substituteInPlace "$out/etc/blackfire/agent.dist" \
> +        --replace '/var/run' '/run'

I wrote already a module for nix-darwin they also don't have any default folders for anything 🙈
