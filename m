From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lemmy: fix ui commit hash
Date: Fri, 25 Aug 2023 20:59:26 +0000
Message-ID: <250396.rc1306147136@nixpkgs.nixlore.dev>
In-Reply-To: <250396.patch.91560ecba8d6@nixpkgs.nixlore.dev>
References: <250396@nixpkgs.nixlore.dev> <250396.patch.91560ecba8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250396#discussion_r1306147136
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -62,6 +62,7 @@ mkYarnPackage {
>    buildPhase = ''
>      # Yarn writes cache directories etc to $HOME.
>      export HOME=$PWD/yarn_home
> +    export COMMIT_HASH=${src.rev}

This doesn't work, as the COMMIT_HASH variable gets overridden in the package.json.

You'd have to either patch the package.json, or go the "fake git binary" route that I mentioned in the original PR.
