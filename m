From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulsar: init at 1.103.0
Date: Sat, 18 Mar 2023 21:09:37 +0000
Message-ID: <221862.rc1141160652@nixpkgs.nixlore.dev>
In-Reply-To: <221862.rc1141045371@nixpkgs.nixlore.dev>
References: <221862@nixpkgs.nixlore.dev> <221862.rc1141045371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221862#discussion_r1141160652
X-GitHub-Login: COLAMAroro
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

The issue is not strictly that I don't want to support aarch64 (actually, there is a Apple package so the package could target Darwin too), it's just that I do not own any non x86-64 Linux systems, so I have no way to decently test if the package is working
