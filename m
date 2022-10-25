From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: Add schema_version
Date: Tue, 25 Oct 2022 15:37:31 +0000
Message-ID: <176701.rc1004652609@nixpkgs.nixlore.dev>
In-Reply-To: <176701.rc1004588580@nixpkgs.nixlore.dev>
References: <176701@nixpkgs.nixlore.dev> <176701.rc1004588580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176701#discussion_r1004652609
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
> @@ -135,6 +149,10 @@ in {
> [...]
>  
> -    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
> +    networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.bind_port ];
> +  };
> +
> +  meta = {
> +    buildDocsInSandbox = false;
>    };

I have switched to `defaultText` with the previously mentioned disadvantage, but added a note in the description of the option. `buildDocsInSandbox` has been dropped.

I think that this poses a somewhat suitable compromise.
