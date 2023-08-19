From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 11:28:46 +0000
Message-ID: <249860.rc1299174724@nixpkgs.nixlore.dev>
In-Reply-To: <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.patch.a9365b9c098a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299174724
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    installShellCompletion --zsh  $completions_dir/_goxlr-client
> +    completions_dir=$(dirname $(find target -name 'goxlr-daemon.bash' | head -n 1))
> +    installShellCompletion --bash $completions_dir/goxlr-daemon.bash
> +    installShellCompletion --fish $completions_dir/goxlr-daemon.fish
> +    installShellCompletion --zsh  $completions_dir/_goxlr-daemon
> +  '';
> +
> +  cargoSha256 = "sha256-6Xw+A5l/bg8kHo5X3tc61Y8PagOSPpeF5Kealg7Y0hM=";

Usually people put it near `src`, so that simple version bump diffs are smaller in size.
