From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Thu, 24 Dec 2020 10:24:45 +0000
Message-ID: <97553.rc548483131@nixpkgs.nixlore.dev>
In-Reply-To: <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.patch.59bd4c1feab3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548483131
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,204 @@
> [...]
> +
> +    # The host running MPD, possibly protected by a password
> +    # ([PASSWORD@]HOSTNAME).
> +    host = ${
> +      (if (cfg.passwordFile != null) then
> +        "{{MPD_PASSWORD}}@"
> +      else if (cfg.password != null) then
> +        "${cfg.password}@"

So this is not needed now.
