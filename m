From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Fri, 25 Dec 2020 17:23:46 +0000
Message-ID: <97553.rc548894951@nixpkgs.nixlore.dev>
In-Reply-To: <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548894951
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,193 @@
> [...]
> +    # HTTP proxy URL.
> +    ${optionalString (cfg.proxy != null) "proxy = ${cfg.proxy}"}
> +
> +    # The location of the mpdscribble log file.  The special value
> +    # "syslog" makes mpdscribble use the local syslog daemon.  On most
> +    # systems, log messages will appear in /var/log/daemon.log then.
> +    # "-" means log to stderr (the current terminal).
> +    log = -

Why did we remove this option? I personally like the idea of having the list of scrobbles also in a separate file. If I remember correctly that this is what this log holds.
