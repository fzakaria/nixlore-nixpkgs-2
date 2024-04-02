From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Tue, 02 Apr 2024 11:07:35 +0000
Message-ID: <256946.rc1547645183@nixpkgs.nixlore.dev>
In-Reply-To: <256946.rc1547151707@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.rc1547151707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1547645183
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/actiona/default.nix b/pkgs/applications/misc/actiona/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  patches =
> +    [
> +      # Set the proper search location for the `.so` files and the translations
> +      ./fix-paths.patch
> +    ]
> +    # Running with TTS support causes the program to freeze for a few seconds every time at startup,
> +    # so we hide it behind an optional flag
> +    ++ lib.optional (!textToSpeechSupport) ./disable-tts.patch;

I'll look at it, and if it doesn't look too bad, I'll change it.
I understand that lists are to be expected assigned to the `patches` attribute, and actually using lists better shows what's going on. Though, there is no chance that the optional list will have more than 1 member, because the patch is specifically made to handle the entire flag.
