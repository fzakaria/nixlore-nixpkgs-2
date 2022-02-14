From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntopng: bump, use a separate user and redis instance
Date: Mon, 14 Feb 2022 10:32:03 +0000
Message-ID: <159538.rc805704667@nixpkgs.nixlore.dev>
In-Reply-To: <159538.rc805576467@nixpkgs.nixlore.dev>
References: <159538@nixpkgs.nixlore.dev> <159538.rc805576467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159538#discussion_r805704667
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ntopng.nix b/nixos/modules/services/networking/ntopng.nix
> @@ -95,7 +95,7 @@ in
>    config = mkIf cfg.enable {
>  
>      # ntopng uses redis for data storage
> -    services.redis.enable = true;
> +    services.redis.servers."".enable = true;

Uh, you are right -- forgot to set it when testing.
