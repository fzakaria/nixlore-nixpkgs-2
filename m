From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Mon, 27 Mar 2023 14:54:31 +0000
Message-ID: <223164.rc1149375578@nixpkgs.nixlore.dev>
In-Reply-To: <223164.rc1148627801@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.rc1148627801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1149375578
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vim.section.md b/doc/languages-frameworks/vim.section.md
> @@ -236,12 +236,13 @@ Run the update script with a GitHub API token that has at least `public_repo` ac
>  
>  ```sh
>  GITHUB_API_TOKEN=my_token ./pkgs/applications/editors/vim/plugins/update.py
> +update

> Would it make sense to split these into separate update.py and add.py scripts

I dont think so, it would hurt discoverability IMO.

> I would prefer it to be the default since the file name is already update.py

if you add a plugin, you update nixpkgs too. I would prefer `updater` as a name, e.g. `pkgs/applications/editors/vim/plugins/updater` but I did not want to make this more confusing.
At first I thought I would add subcommand-specific flags like `--unpin <PKG>` but if we update by default it might be better to have `unpin` as its own command (alternatively update --force <PKG> ? well that can be discussed in a later PR).
