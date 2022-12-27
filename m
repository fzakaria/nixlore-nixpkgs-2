From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/version: Only warn about unset stateVersion if used (lite)
Date: Tue, 27 Dec 2022 16:15:41 +0000
Message-ID: <207958.rc1057768304@nixpkgs.nixlore.dev>
In-Reply-To: <207958.patch.91050a9d9d21@nixpkgs.nixlore.dev>
References: <207958@nixpkgs.nixlore.dev> <207958.patch.91050a9d9d21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207958#discussion_r1057768304
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/macos-builder.nix b/nixos/modules/profiles/macos-builder.nix
> @@ -93,7 +104,23 @@ in
> [...]
> +    Please inspect the trace of the following command to figure out which module
> +    has a dependency on stateVersion.
> +
> +      nix-instantiate --argstr system x86_64-darwin -A darwin.builder --show-trace
> +
> +    or
> +
> +      nix-instantiate --argstr system aarch64-darwin -A darwin.builder --show-trace

Does the `system` need to be explicitly specified?

Also, I try to use long option names (e.g. `--attr`) when possible (especially if the user will likely just copy-and-paste the command)

```suggestion
      nix-instantiate --attr darwin.builder --show-trace
```
