From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Thu, 22 Dec 2022 03:34:58 +0000
Message-ID: <181013.rc1055056093@nixpkgs.nixlore.dev>
In-Reply-To: <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev> <181013.patch.7fb4aae81f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#discussion_r1055056093
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/peroxide.nix b/nixos/modules/services/networking/peroxide.nix
> @@ -0,0 +1,103 @@
> [...]
> +        Type = "simple";
> +        User = "peroxide";
> +        ConfigurationDirectory = "peroxide";
> +        ConfigurationDirectoryMode = "0750";
> +        LogsDirectory = "peroxide";
> +        # Specify just "peroxide" so that the user has write permission, because
> +        # peroxide deletes and recreates the cache directory on startup.
> +        CacheDirectory = "peroxide peroxide/cache";

Upstream [suggestion](https://github.com/ljanyst/peroxide/blob/master/install.sh):
```suggestion
        CacheDirectory = "peroxide peroxide/cache";
        CacheDirectoryMode = "0700";
```
