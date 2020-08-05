From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Wed, 05 Aug 2020 21:01:13 +0000
Message-ID: <93584.rc466001148@nixpkgs.nixlore.dev>
In-Reply-To: <93584.rc465233063@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev> <93584.rc465233063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#discussion_r466001148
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

> Should I add an example for disabling nginx to the deprecation text?

Yes, please. But as this is possible (with a few overrides though), I'd also rephrase the message above.

> Therefore I think it's unnecessary to state anything in the release notes. Do you agree?

As mentioned above, I only tested this against a temporary environment. As I'm always slightly anxious when fiddling around with those kinds of scripts (touching user data) in NixOS, I'd prefer to test this against live-data first. I'll hopefully be able to do this tomorrow (with the fat library I'm hosting in my personal Nextcloud :P). After that I think that this should be good to go :)
