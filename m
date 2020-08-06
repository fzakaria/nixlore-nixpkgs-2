From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Thu, 06 Aug 2020 16:59:19 +0000
Message-ID: <93584.rc466553811@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc465233063@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc465233063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r466553811
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -45,6 +45,12 @@ let
>    inherit (config.system) stateVersion;
>  
>  in {
> +
> +  imports = [
> +    ( mkRemovedOptionModule [ "services" "nextcloud" "nginx" "enable" ]
> +      "The nextcloud module dropped support for other webservers than nginx.")

Tested against my instance, didn't have any problems.
