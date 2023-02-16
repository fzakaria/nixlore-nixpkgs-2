From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefoxpwa: init at 2.7.3
Date: Thu, 16 Feb 2023 20:46:27 +0000
Message-ID: <215905.rc1109006541@nixpkgs.nixlore.dev>
In-Reply-To: <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
References: <215905@nixpkgs.nixlore.dev> <215905.patch.451bb2173aa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215905#discussion_r1109006541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/firefoxpwa/default.nix b/pkgs/tools/networking/firefoxpwa/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +      # Manifest
> +      sed -i "s!/usr/libexec!$out/bin!" manifests/linux.json
> +      install -Dm644 manifests/linux.json $out/lib/mozilla/native-messaging-hosts/firefoxpwa.json
> +
> +      # Completions
> +      install -Dm755 $target/completions/firefoxpwa.bash $out/share/bash-completion/completions/firefoxpwa
> +      install -Dm755 $target/completions/firefoxpwa.fish $out/share/fish/vendor_completions.d/firefoxpwa.fish
> +      install -Dm755 $target/completions/_firefoxpwa $out/share/zsh/vendor-completions/_firefoxpwa

Please use installCompletion
