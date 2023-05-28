From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: switch back to release tarball
Date: Sun, 28 May 2023 14:25:25 +0000
Message-ID: <233550.rc1208563349@nixpkgs.nixlore.dev>
In-Reply-To: <233550.rc1208550462@nixpkgs.nixlore.dev>
References: <233550@nixpkgs.nixlore.dev> <233550.rc1208550462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233550#discussion_r1208563349
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
> @@ -1,33 +1,27 @@
> [...]
> +    url = "https://github.com/helix-editor/helix/releases/download/${version}/helix-${version}-source.tar.xz";
> +    hash = "sha256-3ZEToXwW569P7IFLqz6Un8rClnWrW5RiYKmRVFt7My8=";
> +    stripRoot = false;
> +  };
> +
> +  cargoHash = "sha256-/LCtfyDAA2JuioBD/CDMv6OOxM0B9A3PpuVP/YY5oF0=";
>  
>    nativeBuildInputs = [ installShellFiles makeWrapper ];

> I haven't looked through the nixpkgs history but maybe `git` was available to buildRustPlatform builds in the past and was removed while nixpkgs handled the grammar fetching itself?

Looks like git was available via cargoLock that we were using for tree-sitter. https://github.com/NixOS/nixpkgs/pull/232621/files#diff-ca5625244fa586a1ce711c4fffc9a3d07f382e065458ab3c7d588d2950409cf3L19

Thank you @the-mikedavis.
