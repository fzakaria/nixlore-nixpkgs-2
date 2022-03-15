From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] logrotate: update to freeform
Date: Tue, 15 Mar 2022 00:13:59 +0000
Message-ID: <162063.rc826477715@nixpkgs.nixlore.dev>
In-Reply-To: <162063.rc826464070@nixpkgs.nixlore.dev>
References: <162063@nixpkgs.nixlore.dev> <162063.rc826464070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162063#discussion_r826477715
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/azure-agent.nix b/nixos/modules/virtualisation/azure-agent.nix
> @@ -146,15 +146,11 @@ in
> [...]
> -            monthly
> -            rotate 6
> -            notifempty
> -            missingok
> -        }
> -      '';
> +      settings."/var/log/waagent.log" = {
> +        compress = true;

compress breaks some logs without delaycompress (if e.g. an application keeps writing to the just-rotated logs for a bit and we compress it we'll lose the last lines), so I think it makes more sense left as is.
If we also add delaycompress (would compress .2 files onwards) then I think it probably is ok to enable by default, but no other distro does this (see https://github.com/NixOS/nixpkgs/pull/162063#issuecomment-1060552102 for comparison between distros), so I'm a bit split on this.
