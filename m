From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 23 Dec 2020 22:18:56 +0000
Message-ID: <97553.rc548289379@nixpkgs.nixlore.dev>
In-Reply-To: <97553.rc548227089@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.rc548227089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548289379
X-GitHub-Login: aanderse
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

That sounds like a good idea. The credentials logic is still very new and I don't think we've used it anywhere in NixOS yet. :+1:
