From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeswitch: Unit improvements and add fs_cli
Date: Fri, 05 Jun 2020 18:11:33 +0000
Message-ID: <89558.rc436084798@nixpkgs.nixlore.dev>
In-Reply-To: <89558.patch.644f9e74e759@nixpkgs.nixlore.dev>
References: <89558@nixpkgs.nixlore.dev> <89558.patch.644f9e74e759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89558#discussion_r436084798
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/freeswitch.nix b/nixos/modules/services/misc/freeswitch.nix
> @@ -95,9 +95,11 @@ in {
>            -conf ${configPath} \\
>            -base /var/lib/freeswitch";
>          ExecReload = "${pkg}/bin/fs_cli -x reloadxml";
> -        Restart = "always";
> +        Restart = "on-failure";

What is the use case for this?
