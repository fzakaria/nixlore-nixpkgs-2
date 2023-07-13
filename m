From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixpkgs/NixOS manuals: devmode feature
Date: Thu, 13 Jul 2023 15:26:33 +0000
Message-ID: <243062.rc1262726490@nixpkgs.nixlore.dev>
In-Reply-To: <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
References: <243062@nixpkgs.nixlore.dev> <243062.patch.a064709342b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243062#discussion_r1262726490
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/web-devmode.nix b/pkgs/tools/nix/web-devmode.nix
> @@ -0,0 +1,83 @@
> [...]
> +        --tagstr '{/}' \
> +        ::: \
> +        ${lib.getBin watcher}/bin/watcher \
> +        ${lib.getBin server}/bin/server \
> +        &
> +
> +      child_pid=$!
> +      wait

trap handlers don't need backgrounding this task to work, they run when the shell exits after the deadly signal has terminated the process
