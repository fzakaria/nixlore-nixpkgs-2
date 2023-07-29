From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiobookshelf: init module
Date: Sat, 29 Jul 2023 08:28:09 +0000
Message-ID: <245184.rc1278268365@nixpkgs.nixlore.dev>
In-Reply-To: <245184.rc1273004482@nixpkgs.nixlore.dev>
References: <245184@nixpkgs.nixlore.dev> <245184.rc1273004482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245184#discussion_r1278268365
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -0,0 +1,113 @@
> [...]
> +    systemd.services.audiobookshelf = {
> +      description = "Audiobookshelf is a self-hosted audiobook and podcast server";
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +
> +      serviceConfig = {

@wietsedv Fair enough. I like using systemd wherever possible over bash, but that's merely personal preference. However, it would be good to use the tmpfiles snippet I mentioned in another comment if you're not going to use `StateDirectory` so that the folder is created at first run.
