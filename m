From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Allow local builds when --target-host is used again
Date: Thu, 12 Jan 2023 19:28:30 +0000
Message-ID: <210382.rc1068547981@nixpkgs.nixlore.dev>
In-Reply-To: <210382.rc1068367953@nixpkgs.nixlore.dev>
References: <210382@nixpkgs.nixlore.dev> <210382.rc1068367953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210382#discussion_r1068547981
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -67,6 +67,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - In `mastodon` it is now necessary to specify location of file with `PostgreSQL` database password. In `services.mastodon.database.passwordFile` parameter default value `/var/lib/mastodon/secrets/db-password` has been changed to `null`.
>  
> +- The `--target-host` and `--build-host` options of `nixos-rebuild` don't treat the `localhost` value special anymore. The empty string must now be used to force a local deployment/build.

Maybe something like:

> Specifying a target host without a build host will not default the latter to the former. Additionally, the `--target-host` and `--build-host` options of `nixos-rebuild` no longer treat the `localhost` value specially – to build on/deploy to local machine, omit the relevant flag.
