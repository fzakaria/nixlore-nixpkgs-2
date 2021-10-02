From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add webroots to ReadWritePaths
Date: Sat, 02 Oct 2021 12:58:38 +0000
Message-ID: <139311.rc720676622@nixpkgs.nixlore.dev>
In-Reply-To: <139311.patch.73846b372fe9@nixpkgs.nixlore.dev>
References: <139311@nixpkgs.nixlore.dev> <139311.patch.73846b372fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139311#discussion_r720676622
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -235,6 +243,7 @@ let
>  
>          StateDirectory = "acme/${cert}";
>  
> +        ReadWritePaths = commonServiceConfig.ReadWritePaths ++ webroots;

I wonder: Does the selfsign service really need access to the webroot? What for?
