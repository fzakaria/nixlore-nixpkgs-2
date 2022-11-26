From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: sync nginx configuration with upstream's recommendation
Date: Sat, 26 Nov 2022 02:22:35 +0000
Message-ID: <198130.rc1032726475@nixpkgs.nixlore.dev>
In-Reply-To: <198130.rc1022627093@nixpkgs.nixlore.dev>
References: <198130@nixpkgs.nixlore.dev> <198130.rc1022627093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198130#discussion_r1032726475
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -587,27 +601,166 @@ in {
> [...]
> +          priority = 2210;
> +
> +          extraConfig = ''
> +            add_header Cache-Control 'public, max-age=2419200, must-revalidate';
> +            ${nginxCommonHeaders}
> +          '';
> +        };
> +

in #202408 i declare `sidekiqUnits` which calls `lib.attrsets.mapAttrs'` to transform `cfg.sidekiqProcesses` (an attrset of attrsets containing `jobClasses` and `threads`) into a bunch of systemd units based on a template. I then merge those units with the rest of the config using `lib.attrsets.recursiveUpdate`.

I think you could take a similar approach here by declaring an attrset of attrsets containing things like the cache-control max-age and the headers to use. you could also have an `extraAttrs` attr that you merge into the location's attrset and taking precedence over whatever's in the template, if you wanted maximum flexibility for setting location-specific settings, or you could have an `extraConfig` attr that is simply appended.
