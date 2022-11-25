From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Fri, 25 Nov 2022 08:30:28 +0000
Message-ID: <202408.c1327154117@nixpkgs.nixlore.dev>
In-Reply-To: <202408@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#issuecomment-1327154117
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > using the `jobClassLabel` there was your suggestion
> 
> Sorry, I didn't fully check the PR.
> 
> Instead of `,` it is better to leave `-`.
> 
> ```diff
> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> index f8998a002af..61d413c2a51 100644
> --- a/nixos/modules/services/web-apps/mastodon.nix
> +++ b/nixos/modules/services/web-apps/mastodon.nix
> @@ -105,7 +105,7 @@ let
>    sidekiqUnits = lib.attrsets.mapAttrs' (name: processCfg:
>      lib.nameValuePair "mastodon-sidekiq-${name}" (let
>        jobClassArgs = lib.concatStringsSep " " (builtins.map (c: "-q ${c}") processCfg.jobClasses);
> -      jobClassLabel = lib.concatStringsSep "," ([""] ++ processCfg.jobClasses);
> +      jobClassLabel = lib.concatStringsSep "-" ([""] ++ processCfg.jobClasses);
>        threads = toString (if processCfg.threads == null then cfg.sidekiqThreads else processCfg.threads);
>      in {
>        after = [ "network.target" "mastodon-init-dirs.service" ]
> ```

Changed it back to using spaces, it's used in the `description` field which already contains a space. I prefer the way `Mastodon sidekiq default push pull` looks to `Mastodon sidekiq-default-push-pull`.
