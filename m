From: "jdreaver" <jdreaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 16:07:56 +0000
Message-ID: <136039.rc725661459@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc722317458@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc722317458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r725661459
X-GitHub-Login: jdreaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
> @@ -0,0 +1,73 @@
> [...]
> +      description = "Prowlarr";
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        User = cfg.user;
> +        Group = cfg.group;

Also, users of these packages often want tight control over what user and group are used (specifically what `uid`/`gid` are used) since these *arr apps often touch the same files. For example, I run a torrent application in a container, and I have a `media` user with `uid = 1001`. I make sure that the `uid` in the container matches the `uid` for user for prowlarr, radarr, sonarr, etc outside of the container so I don't get file permissions errors. Would `DynamicUser` support that?
