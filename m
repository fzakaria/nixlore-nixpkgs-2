From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: add assertion for only allowing one sidekiq scheduler queue
Date: Sat, 08 Apr 2023 23:20:31 +0000
Message-ID: <225005.rc1161169039@nixpkgs.nixlore.dev>
In-Reply-To: <225005.patch.431ccf26e49e@nixpkgs.nixlore.dev>
References: <225005@nixpkgs.nixlore.dev> <225005.patch.431ccf26e49e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225005#discussion_r1161169039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -513,6 +513,17 @@ in {
> [...]
> +          (lib.mapAttrsToList
> +            (_: v: builtins.elem "scheduler" v.jobClasses || v.jobClasses == [ ])
> +            cfg.sidekiqProcesses);
> +        message = ''
> +          There can be only one Sidekiq queue in
> +          services.mastodon.sidekiqProcesses with jobClass
> +          "scheduler".
> +        '';

```suggestion
        message = "There must be one and only one Sidekiq queue in services.mastodon.sidekiqProcesses with jobClass \"scheduler\".";
```
