From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Fri, 25 Dec 2020 20:31:46 +0000
Message-ID: <97553.rc548909350@nixpkgs.nixlore.dev>
In-Reply-To: <97553.rc548894951@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.rc548894951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548909350
X-GitHub-Login: Sohalt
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

It does not only hold lists of scrobbles but also other logging output. There is the journal, which is used to store a list of scrobbles when there is no connection to the scrobble server.
Since the service runs as `DynamicUser` it does not make too much sense to be able to specify a separate location, because the service won't have access (I could add `ReadWritePaths`, but I don't think it's really necessary. `-` will make mpdscribble log to the systemd journal.
