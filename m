From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 23 Dec 2020 22:03:44 +0000
Message-ID: <97553.rc548278742@nixpkgs.nixlore.dev>
In-Reply-To: <97553.rc548227089@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.rc548227089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548278742
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,236 @@
> [...]
> +      description = "mpdscribble mpd scrobble client";
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "mpdscribble";
> +        RuntimeDirectory = "mpdscribble";
> +        RuntimeDirectoryMode = "700";
> +        ExecStartPre = preStart;

Thanks! I've gone for the 3rd option for now, since it was the easiest. Maybe this should be replaced with systemd credentials logic in the future, but I think the logic in the `preStart` script is fairly minimal and safe to run as root.
