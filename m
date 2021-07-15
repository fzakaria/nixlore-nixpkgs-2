From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wofi-emoji: init at unstable-2021-05-24
Date: Thu, 15 Jul 2021 17:33:05 +0000
Message-ID: <130260.rc670674732@nixpkgs.nixlore.dev>
In-Reply-To: <130260.patch.dec3698feb40@nixpkgs.nixlore.dev>
References: <130260@nixpkgs.nixlore.dev> <130260.patch.dec3698feb40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130260#discussion_r670674732
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wofi-emoji/default.nix b/pkgs/applications/misc/wofi-emoji/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [ jq ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    cp "${emojiJSON.src}/db/emoji.json" .
> +    substituteInPlace build.sh \
> +      --replace 'curl https://raw.githubusercontent.com/github/gemoji/master/db/emoji.json' 'cat emoji.json'

Move that to postPatch.
