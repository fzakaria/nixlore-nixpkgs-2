From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Wed, 22 May 2024 11:46:36 +0000
Message-ID: <143820.rc1609805628@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1609805628
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp b/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp
> @@ -0,0 +1,476 @@
> [...]
> +    unsigned tokens_held{0};
> +    unsigned limit{std::numeric_limits<unsigned>::max()};
> +    PollHandle poll;
> +};
> +
> +struct stat jobserver_st = {
> +    .st_ino = FUSE_ROOT_ID,
> +    .st_mode = S_IFREG | 0660,

apparently this need to be `0666` now to work properly (it seems group mapping in the sandbox has changed and now the access permissions no longer work?). that'll need `/run/nixos-jobserver` outside the sandbox to be `0700` or something to prevent interference from non-nixbld users, but that should be fine.
