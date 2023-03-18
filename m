From: "ysndr" <ysndr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 19:43:49 +0000
Message-ID: <221862.rc1141123179@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1141045371@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1141045371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141123179
X-GitHub-Login: ysndr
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

If we add `aarch64` to platforms we should also allow that here..
Though, broken is not quite right anyway. Isn't there more precise platforms..?
platforms should just be `x86_64-linux` and `aarch64-linux` unless you want to figure out darwin..
