From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Fri, 21 Jan 2022 18:33:44 +0000
Message-ID: <141018.rc789905241@nixpkgs.nixlore.dev>
In-Reply-To: <141018.patch.e5e21d765251@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev> <141018.patch.e5e21d765251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#discussion_r789905241
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -605,8 +615,9 @@ in {
>                'datadirectory' => '${cfg.home}/data',
>                'skeletondirectory' => '${cfg.skeletonDirectory}',
>                ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
> -              'log_type' => 'syslog',
> -              'log_level' => '${builtins.toString cfg.logLevel}',
> +              'log_type' => '${cfg.logType}',
> +              ${optionalString cfg.logFile "'logfile' => '${cfg.logFile}',"}

This doesn't evaluate, in *any* case:

```
error: value is a string while a Boolean was expected
```

with `logFile` being declared and

```
error: value is null while a Boolean was expected
```

Please fix this accordingly and test the changes e.g. using a VM test (you can perform a single run via e.g. `nix-build nixos/tests/nextcloud -A basic23`).

Also, please make sure that your commit messages adhere to our [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
