From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mpdscribble: init
Date: Fri, 25 Dec 2020 20:36:28 +0000
Message-ID: <97553.rc548909746@nixpkgs.nixlore.dev>
In-Reply-To: <97553.rc548894532@nixpkgs.nixlore.dev>
References: <97553@nixpkgs.nixlore.dev> <97553.rc548894532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97553#discussion_r548909746
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mpdscribble.nix b/nixos/modules/services/audio/mpdscribble.nix
> @@ -0,0 +1,193 @@
> [...]
> +          passwordFile = "/run/secrets/lastfm_password";
> +        };
> +      };
> +      description = ''
> +        Endpoints to scrobble to.
> +        If the endpoint is one of "${
> +          concatStringsSep "\", \"" (attrNames endpointUrls)
> +        }" the url is set automatically.

Not sure I understand you correctly. You can set an arbitrary url for an arbitrary endpoint, but when you use one of the predefined endpoints, there is already a default with the "official" endpoint for those services (defined [here](https://github.com/NixOS/nixpkgs/blob/412f39b6cdb1d2b85435c7eb81bf11012a3c75c2/nixos/modules/services/audio/mpdscribble.nix#L138)).
