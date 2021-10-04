From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add webroots to ReadWritePaths
Date: Mon, 04 Oct 2021 08:12:15 +0000
Message-ID: <139311.rc721133724@nixpkgs.nixlore.dev>
In-Reply-To: <139311.rc720676622@nixpkgs.nixlore.dev>
References: <139311@nixpkgs.nixlore.dev> <139311.rc720676622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139311#discussion_r721133724
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/acme.nix b/nixos/modules/security/acme.nix
> @@ -235,6 +243,7 @@ let
>  
>          StateDirectory = "acme/${cert}";
>  
> +        ReadWritePaths = commonServiceConfig.ReadWritePaths ++ webroots;

Indeed, looking at the script, I don't think we need a write access for a selfsigned renewal.

> To solve the second point all you really have to do is add the webroots only in serviceConfig around line 243

^ line 243 being the self-signed certificate service, it lead me to think I was missing something.

That being said, we might both missing something here :smile: 

@m1cr0man did you mistakenly pointed to the self-signed renewal part instead of the acme part or are we actually missing something?
