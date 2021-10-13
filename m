From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/docker: add daemon.settings option
Date: Wed, 13 Oct 2021 20:21:51 +0000
Message-ID: <141549.rc728418199@nixpkgs.nixlore.dev>
In-Reply-To: <141549.rc728402783@nixpkgs.nixlore.dev>
References: <141549@nixpkgs.nixlore.dev> <141549.rc728402783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141549#discussion_r728418199
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
> @@ -173,6 +188,7 @@ in
>                ${cfg.package}/bin/dockerd \
>                  --group=docker \
>                  --host=fd:// \
> +                --config-file=${daemonConfigFile} \
>                  --log-driver=${cfg.logDriver} \
>                  ${optionalString (cfg.storageDriver != null) "--storage-driver=${cfg.storageDriver}"} \

Yes! Though I thought I'd first introduce this before refactoring it all away. I'd also like to add `enableIPv6` option.

Do you think the refactoring should all go in this PR?
