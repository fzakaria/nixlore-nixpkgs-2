From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Tue, 06 Dec 2022 18:14:20 +0000
Message-ID: <202408.rc1041303849@nixpkgs.nixlore.dev>
In-Reply-To: <202408.rc1041082412@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.rc1041082412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1041303849
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -190,12 +223,53 @@ in {
> [...]
>  
> +      sidekiqProcesses = lib.mkOption {
> +        description = lib.mdDoc "How many Sidekiq processes should be used to handle background jobs, and which job classes they handle.";
> +        type = with lib.types; attrsOf (submodule {
> +          options = {
> +            jobClasses = lib.mkOption {
> +              type = listOf (enum [ "default" "push" "pull" "mailers" "scheduler" "ingress" ]);
> +              description = lib.mdDoc "If not empty, which job classes should be executed by this process. *Only one process should handle the 'scheduler' class.*";

I really like the idea of doing this, but I'm not sure exactly how to go about it. Do you have any ideas off the top of your head? If not I'll play around with the repl a bit.
