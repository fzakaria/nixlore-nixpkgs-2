From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shairport-sync: add firewall rules
Date: Thu, 02 Dec 2021 16:24:12 +0000
Message-ID: <148049.rc761259901@nixpkgs.nixlore.dev>
In-Reply-To: <148049.patch.ea90c516e79a@nixpkgs.nixlore.dev>
References: <148049@nixpkgs.nixlore.dev> <148049.patch.ea90c516e79a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148049#discussion_r761259901
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -36,6 +36,14 @@ in
>          '';
>        };
>  
> +      openFirewall = mkOption {
> +        type = types.bool;
> +        default = true;

```suggestion
        default = false;
```

Oh, sorry, I missed this first time around. We have a policy where the `default` value here **must** be `false` for every `openFirewall` option except for `services.ssh.openFirewall`.
