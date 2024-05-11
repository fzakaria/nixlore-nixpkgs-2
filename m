From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 16:22:08 +0000
Message-ID: <143820.rc1597473221@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597320404@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597320404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597473221
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp b/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp
> @@ -0,0 +1,463 @@
> [...]
> +static std::optional<std::vector<char>> acl;
> +
> +static unsigned tokens = 0;
> +static std::unordered_set<Context*> poll_waiters;
> +static std::unordered_map<fuse_req_t, Context*> read_waiters;
> +
> +static void wake_waiters()
> +{

could probably use a comment that says this *does* cause a thundering herd and inadvertently prioritize blocking io due to api limitation. feels like the kind of operational problem *someone* might end up running into one day and should possibly be documented as known.
