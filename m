From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Allow local builds when --target-host is used again
Date: Thu, 12 Jan 2023 17:02:05 +0000
Message-ID: <210382.rc1068376188@nixpkgs.nixlore.dev>
In-Reply-To: <210382.rc1068367953@nixpkgs.nixlore.dev>
References: <210382@nixpkgs.nixlore.dev> <210382.rc1068367953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210382#discussion_r1068376188
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -67,6 +67,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - In `mastodon` it is now necessary to specify location of file with `PostgreSQL` database password. In `services.mastodon.database.passwordFile` parameter default value `/var/lib/mastodon/secrets/db-password` has been changed to `null`.
>  
> +- The `--target-host` and `--build-host` options of `nixos-rebuild` don't treat the `localhost` value special anymore. The empty string must now be used to force a local deployment/build.

The empty string is now the only way to reset to local behavior.

I was thinking about cases where `nixos-rebuild` is wrapped by another script (which is what I do), which pre-fills those options and the user might want to restore the default.

The script might contain something like this:

```shell
exec nixos-rebuild --build-host builder --flake myconfigs#host "$@"
```

*Edit:* I just realized, the wording is suggesting it has to be specified. Will try to rephrase it.
