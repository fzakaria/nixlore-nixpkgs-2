From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Wed, 09 Sep 2020 19:48:44 +0000
Message-ID: <97553.rc485877078@nixpkgs.nixlore.dev>
In-Reply-To: <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r485877078
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,183 @@
> [...]
> +    verbose = ${toString cfg.verbose}
> +
> +    # How often should mpdscribble save the journal file? [seconds]
> +    journal_interval = ${toString cfg.journalInterval}
> +
> +    # The host running MPD, possibly protected by a password
> +    # ([PASSWORD@]HOSTNAME).
> +    host = ${cfg.host}

@Sohalt I was trying to suggest, that mpd's password shouldn't be plain visible here, and more over, at the store. You should use a `environment.etc.` file, with the proper permissions for the `mpdscribble` user. But, this is a dumb request when we do write to the store the mpd passwords - without https://github.com/NixOS/nixpkgs/pull/95599 . Could you give me a hand there with a review / test please?
