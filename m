From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:35:33 +0000
Message-ID: <251687.rc1431412459@nixpkgs.nixlore.dev>
In-Reply-To: <251687.rc1431384692@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev> <251687.rc1431384692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#discussion_r1431412459
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cryptpad.nix b/nixos/modules/services/web-apps/cryptpad.nix
> @@ -161,9 +160,6 @@ in {
>      })
>      (mkIf cfg.nginx.enable {
>        assertions = [
> -        { assertion = nginx.enable;

Sorry, I've been working on this while you were rebasing so this may still be a bit outdated. I think this gets solved by making the entire Nginx reverse proxy optional like so: https://github.com/NixOS/nixpkgs/commit/73e025a03b84383b4e873ec68bf72bbbcf990c9d

When I'm unsure of what is expected, I go and look at some huge project's NixOS module for inspiration, in this case [Mastodon](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/web-apps/mastodon.nix).
They just make the reverse proxy something you can turn off and customize if you like. So that way if you don't enable Nginx in this Cryptpad module, all it does is start the app server on localhost:3000. This leaves you free to configure a reverse proxy configuration of your choosing, including ACME settings.

So in my [latest commit](https://github.com/NixOS/nixpkgs/commit/73e025a03b84383b4e873ec68bf72bbbcf990c9d), yes some Nginx settings will get set, but you're free to opt out by setting `configureNginx` to false and do your own thing. That sidesteps the issue of what should and what shouldn't be enabled. What do you think?
