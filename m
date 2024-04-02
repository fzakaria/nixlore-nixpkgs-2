From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actiona: init at 3.10.2
Date: Tue, 02 Apr 2024 05:17:01 +0000
Message-ID: <256946.rc1547151707@nixpkgs.nixlore.dev>
In-Reply-To: <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
References: <256946@nixpkgs.nixlore.dev> <256946.patch.c669611bf24d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256946#discussion_r1547151707
X-GitHub-Login: drupol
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

Using `lib.optionals` might be a better strategy. I recognize that both approaches have technical advantages. However, explicitly using brackets to denote a list has its benefits, particularly since it clearly signals that the output is a `list`. This is especially relevant when dealing with the `patches` attribute, which expects a `list`. Adopting this method aligns with the expected structure and simplifies understanding Nix language constructs, reducing cognitive load.
