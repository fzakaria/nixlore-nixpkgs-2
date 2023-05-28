From: "the-mikedavis" <the-mikedavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: switch back to release tarball
Date: Sun, 28 May 2023 13:30:13 +0000
Message-ID: <233550.rc1208550462@nixpkgs.nixlore.dev>
In-Reply-To: <233550.patch.7b1a8e10ab58@nixpkgs.nixlore.dev>
References: <233550@nixpkgs.nixlore.dev> <233550.patch.7b1a8e10ab58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233550#discussion_r1208550462
X-GitHub-Login: the-mikedavis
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

`git` must be available during the build: we use the `git` binary to check the revisions of the grammar repositories and fetch them if they're not what we expect.

The grammar sources are checked out at the proper revisions in the source tarball so I believe the "No such file or directory" is about the git binary instead.

I haven't looked through the nixpkgs history but maybe `git` was available to buildRustPlatform builds in the past and was removed while nixpkgs handled the grammar fetching itself?
