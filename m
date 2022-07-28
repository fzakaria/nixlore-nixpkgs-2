From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Thu, 28 Jul 2022 20:21:02 +0000
Message-ID: <180732.rc932634916@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc932590236@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc932590236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r932634916
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,229 @@
> [...]
> +    wrapQtApp $out/bin/sonic-pi \
> +      --prefix PATH : ${lib.makeBinPath [ ruby supercollider-with-sc3-plugins jack2 ]}
> +
> +    # If ImGui was built
> +    if [ -x $out/app/build/gui/imgui/sonic-pi-imgui ]; then
> +      # Wrap ImGui into bin
> +      makeWrapper $out/app/build/gui/imgui/sonic-pi-imgui $out/bin/sonic-pi-imgui \
> +        --argv0 '$0' \

Oh sweet the shell `makeWrapper` supports `--inherit-argv0` now too! It didn't when I first wrote this part. The manual might need to be updated though: https://nixos.org/manual/nixpkgs/unstable/#fun-wrapProgram (out of scope for this PR)
