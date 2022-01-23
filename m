From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.manta: add completion
Date: Sun, 23 Jan 2022 16:16:04 +0000
Message-ID: <155921.rc790298215@nixpkgs.nixlore.dev>
In-Reply-To: <155921.rc790179943@nixpkgs.nixlore.dev>
References: <155921@nixpkgs.nixlore.dev> <155921.rc790179943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155921#discussion_r790298215
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -199,6 +199,25 @@ let
> [...]
> +
> +        node ./lib/create_client.js
> +        echo "# node-manta tools v$(cat package.json | json version) completion" >> $completion_file
> +        echo $completion_cmds | xargs -n1 basename | sed -E 's/(.*)/#   \1(1)/' >> $completion_file
> +        echo "" >> $completion_file
> +        for cmd in $completion_cmds; do \
> +          $cmd --completion | grep -v '^#' >> $completion_file; \
> +        done

Answering this myself: after a quick test, it's really unneeded, because we generate a `$cmd.bash` file for each command instead of one big completion file holding all the subcommands. It's a lot better like this, because before the resulting file had to be `source`d in an extra step afterwards.
