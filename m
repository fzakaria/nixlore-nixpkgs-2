From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dhcpcd: 8.1.4 -> 9.4.1, module updates, enable privsep
Date: Mon, 20 Dec 2021 08:54:13 +0000
Message-ID: <147516.rc772181198@nixpkgs.nixlore.dev>
In-Reply-To: <147516.rc759557631@nixpkgs.nixlore.dev>
References: <147516@nixpkgs.nixlore.dev> <147516.rc759557631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147516#discussion_r772181198
X-GitHub-Login: dminuoso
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

Does dhcpd manage this directory?

It seems we should also explicitly manage this with RuntimeDirectory, that would prevent situations where dhcpd might forget to clean up after itself.
