From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/version: Only warn about unset stateVersion if used (lite)
Date: Tue, 27 Dec 2022 16:18:22 +0000
Message-ID: <207958.rc1057769833@nixpkgs.nixlore.dev>
In-Reply-To: <207958.patch.91050a9d9d21@nixpkgs.nixlore.dev>
References: <207958@nixpkgs.nixlore.dev> <207958.patch.91050a9d9d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207958#discussion_r1057769833
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -93,7 +104,23 @@ in
> [...]
> +
> +      nix-instantiate --argstr system x86_64-darwin -A darwin.builder --show-trace
> +
> +    or
> +
> +      nix-instantiate --argstr system aarch64-darwin -A darwin.builder --show-trace
> +
> +    If this error occurred while evaluating the static part of the option

This paragraph might not be necessary because the macOS builder disables documentation: https://github.com/NixOS/nixpkgs/blob/e52e5e0e6bfb34b2eaba08eda8c55e8b79cb4136/nixos/modules/profiles/macos-builder.nix#L27-L28
