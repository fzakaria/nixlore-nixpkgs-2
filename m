From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Tue, 06 Dec 2022 14:45:28 +0000
Message-ID: <202408.rc1041068639@nixpkgs.nixlore.dev>
In-Reply-To: <202408.rc1039901320@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.rc1039901320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1041068639
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -190,12 +223,53 @@ in {
> [...]
> +        default = {
> +          all = {
> +            jobClasses = [ ];
> +            threads = null;
> +          };
> +        };
> +        example = {
> +          all = {

~~I think it is a good name on our side, but I'm wondering how sidekiq would create the correct queues when being run with the default configuration? It would be started with `-q all` then, right?~~

*Edit:* Sorry just realised that the `all` name never reaches the command line. So `jobClasses = [ ]` means that the systemd service will run all the queues, and if there is an entry in the list, it will only run that queue?
