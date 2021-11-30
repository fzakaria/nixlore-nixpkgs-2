From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dhcpcd: 8.1.4 -> 9.4.1, module updates, enable privsep
Date: Tue, 30 Nov 2021 18:35:25 +0000
Message-ID: <147516.rc759557631@nixpkgs.nixlore.dev>
In-Reply-To: <147516.patch.971adf24eb81@nixpkgs.nixlore.dev>
References: <147516@nixpkgs.nixlore.dev> <147516.patch.971adf24eb81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147516#discussion_r759557631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dhcpcd.nix b/nixos/modules/services/networking/dhcpcd.nix
> @@ -207,13 +207,19 @@ in
>  
>          serviceConfig =
>            { Type = "forking";
> -            PIDFile = "/run/dhcpcd.pid";
> +            PIDFile = "/run/dhcpcd/pid";

Is this the upstream default? I would expect it to be like this

```suggestion
            PIDFile = "/run/dhcpcd/dhcpcd.pid";
```
