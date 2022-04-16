From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] replay-io: init at 20220516-372662e7c79d-a9c63f38ea9b, replay-node-cli: init at 20220506-096c12cb47eb-a1d05f422dff
Date: Sat, 16 Apr 2022 08:10:56 +0000
Message-ID: <166813.rc851601333@nixpkgs.nixlore.dev>
In-Reply-To: <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev> <166813.patch.9668f99fa2d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813#discussion_r851601333
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    installPhase = ''
> +        mkdir -p $out
> +        cp -r * $out
> +        mkdir $out/bin
> +        makeWrapper $out/replay \
> +          $out/bin/replay-io \
> +          --set "RECORD_REPLAY_DRIVER" "$out/linux-recordreplay.so"
> +    '';

Please add `runHook preInstall` and `runHook postInstall` at the beginning/end of the `installPhase`. That way people can customize the installPhase via `overrideAttrs` in e.g. overlays more easily.
