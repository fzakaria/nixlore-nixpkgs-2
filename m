From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes ssm-agent for 21.05
Date: Sun, 09 May 2021 00:18:24 +0000
Message-ID: <121758.rc628812338@nixpkgs.nixlore.dev>
In-Reply-To: <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
References: <121758@nixpkgs.nixlore.dev> <121758.patch.4bacd485c0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121758#discussion_r628812338
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ssm-agent.nix b/nixos/modules/services/misc/ssm-agent.nix
> @@ -62,5 +64,10 @@ in {
>        isNormalUser = true;
>        group = "ssm-user";
>      };
> +
> +    environment.etc."amazon/ssm/seelog.xml".source = "${cfg.package}/seelog.xml.template";
> +
> +    environment.etc."amazon/ssm/amazon-ssm-agent.json.template".source =  "${cfg.package}/etc/amazon/ssm/amazon-ssm-agent.json.template";

```suggestion
    environment.etc."amazon/ssm/amazon-ssm-agent.json".source =  "${cfg.package}/etc/amazon/ssm/amazon-ssm-agent.json.template";
```
