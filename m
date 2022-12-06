From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Tue, 06 Dec 2022 21:05:19 +0000
Message-ID: <202408.rc1041458698@nixpkgs.nixlore.dev>
In-Reply-To: <202408.rc1041082412@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.rc1041082412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1041458698
X-GitHub-Login: erictapen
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

Maybe something like this?

```nix
lib.count
  (x: x)
  (lib.mapAttrsToList
    (_: v: builtins.elem "scheduler" v.jobClasses || v.jobClasses == [] )
    { a.jobClasses = [ "scheduler" ]; b.jobClasses = [ "bla" ]; })
```

The result should probably be exactly one? Or just not larger than one?
