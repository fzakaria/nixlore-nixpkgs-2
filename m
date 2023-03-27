From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] use subcommands in plugin updaters
Date: Mon, 27 Mar 2023 00:32:09 +0000
Message-ID: <223164.rc1148684266@nixpkgs.nixlore.dev>
In-Reply-To: <223164.rc1148627801@nixpkgs.nixlore.dev>
References: <223164@nixpkgs.nixlore.dev> <223164.rc1148627801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223164#discussion_r1148684266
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

I guess we could (not requiring a subparser) but I am not keen of that, I feel like it would defeat the purpose of the PR to make a cleaner distinction. 
In case someone doesn't mention, the error looks descriptive enough
```
$ pkgs/applications/editors/vim/plugins/update.py
usage: update.py [-h] {add,update} ...
update.py: error: the following arguments are required: command
```
