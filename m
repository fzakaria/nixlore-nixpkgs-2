From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreddit: 0.22.7 -> 0.22.9
Date: Sat, 28 May 2022 09:37:38 +0000
Message-ID: <173843.rc884109237@nixpkgs.nixlore.dev>
In-Reply-To: <173843.r988447526@nixpkgs.nixlore.dev>
References: <173843@nixpkgs.nixlore.dev> <173843.r988447526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173843#discussion_r884109237
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/libreddit.nix b/nixos/modules/services/misc/libreddit.nix
> @@ -56,6 +56,26 @@ in
>            AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
>            Restart = "on-failure";
>            RestartSec = "2s";
> +          DeviceAllow = "";
> +          LockPersonality = "yes";

```suggestion
          LockPersonality = true;
```

Not 100% sure about this, but I usually see `true` rather than `"yes"` in nixpkgs systemd options.
