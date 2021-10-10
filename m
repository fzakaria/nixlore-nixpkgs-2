From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prowlarr: init at 0.1.1.978
Date: Sun, 10 Oct 2021 16:21:15 +0000
Message-ID: <136039.rc725663236@nixpkgs.nixlore.dev>
In-Reply-To: <136039.rc722317458@nixpkgs.nixlore.dev>
References: <136039@nixpkgs.nixlore.dev> <136039.rc722317458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136039#discussion_r725663236
X-GitHub-Login: mweinelt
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

As far as I understand prowlarr (like jackett) provides a search index for other *arr apps. I assumed they do that via an API, not via shared files, am I wrong?

So I can imagine why you'd want radarr/sonarr/lidarr to be somewhat intermingled permissions-wise with your bittorrent client, but I don't see the same use case for the search indexers.

I'd honestly make a case by case decision. If we don't need these options here, then let's just remove them here.
