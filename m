From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 20:29:27 +0000
Message-ID: <221862.rc1141150358@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1141045371@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1141045371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141150358
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pulsar/default.nix b/pkgs/applications/editors/pulsar/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      A Community-led Hyper-Hackable Text Editor, Forked from Atom, built on Electron.
> +      Designed to be deeply customizable, but still approachable using the default configuration.
> +    '';
> +    homepage = "https://github.com/pulsar-edit/pulsar";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.mit;
> +    platforms = platforms.x86_64;
> +    broken = stdenv.targetPlatform.system != "x86_64-linux";

https://nixos.org/manual/nixpkgs/stable/#sec-allow-unsupported-system

> The difference between a package being unsupported on some system and being broken is admittedly a bit fuzzy. If a program ought to work on a certain platform, but doesn’t, the platform should be included in `meta.platforms`, but marked as broken with e.g. `meta.broken = !hostPlatform.isWindows`. Of course, this begs the question of what "ought" means exactly. That is left to the package maintainer.

My interpretation: "ought to work on x" is what the software should run on, so I would include Aarch64 and Darwin in `platforms`. But since the packaging only fetches & handles the archive for `x86_64-linux` right now, I would add everything else to `broken`. Once `aarch64-linux` or `*-darwin` is actually handled, I would then adjust `broken` accordingly.

In the end, the only difference is whether the error message says "not supported" or "broken". My suggestions for both `platforms` and `broken` are how I would handle them, ultimately I'm fine with leaving them as is if whoever maintains this wants to have them like that though.
