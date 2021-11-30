From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dhcpcd: 8.1.4 -> 9.4.1, module updates, enable privsep
Date: Tue, 30 Nov 2021 18:47:31 +0000
Message-ID: <147516.rc759566552@nixpkgs.nixlore.dev>
In-Reply-To: <147516.rc759557631@nixpkgs.nixlore.dev>
References: <147516@nixpkgs.nixlore.dev> <147516.rc759557631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147516#discussion_r759566552
X-GitHub-Login: pennae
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

yes :/ though technically the upstream default is `/var/run/dhpcd/pid`, this elides that `/var/run -> /run` link
