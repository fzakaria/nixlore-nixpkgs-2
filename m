From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/anki-sync-server: init
Date: Wed, 27 Sep 2023 22:01:44 +0000
Message-ID: <257692.rc1339270219@nixpkgs.nixlore.dev>
In-Reply-To: <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
References: <257692@nixpkgs.nixlore.dev> <257692.patch.b474de47797e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257692#discussion_r1339270219
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
> @@ -0,0 +1,153 @@
> [...]
> +    # each password file is passed as a systemd credential, which is mounted in
> +    # a file system exposed to the service. Here we read the passwords from
> +    # the credential files to pass them as environment variables to the Anki
> +    # sync server.
> +    ${
> +      concatMapStringsSep
> +      "\n"
> +      (x: ''export SYNC_USER${toString x.i}=${strings.escapeShellArg x.user.username}:"''$(cat "''${CREDENTIALS_DIRECTORY}/"${strings.escapeShellArg x.user.username})"'')

```suggestion
      (x: ''export SYNC_USER${toString x.i}=${escapeShellArg x.user.username}:"''$(cat "''${CREDENTIALS_DIRECTORY}/"${escapeShellArg x.user.username})"'')
```
