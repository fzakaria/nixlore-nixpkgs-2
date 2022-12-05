From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Mon, 05 Dec 2022 17:40:35 +0000
Message-ID: <202408.rc1039895234@nixpkgs.nixlore.dev>
In-Reply-To: <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.patch.f5470fefa9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1039895234
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -190,12 +223,53 @@ in {
>          type = lib.types.port;
>          default = 55002;
>        };
> +
>        sidekiqThreads = lib.mkOption {
> -        description = lib.mdDoc "Worker threads used by the mastodon-sidekiq service.";
> +        description = lib.mdDoc "Worker threads used by the mastodon-sidekiq-all service. If `sidekiqProcesses` is configured and any processes specify null `threads`, this value is used.";

```suggestion
        description = lib.mdDoc "Worker threads used by the mastodon-sidekiq-* services. If `sidekiqProcesses` is configured and any processes specify null `threads`, this value is used.";
```

This doesn't apply only to mastodon-sidekiq-all, right? Also could you put this line in a multi-line-string and wrap it?
