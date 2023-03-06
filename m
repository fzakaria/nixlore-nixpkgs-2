From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: update configuration
Date: Mon, 06 Mar 2023 00:30:38 +0000
Message-ID: <208605.rc1125766049@nixpkgs.nixlore.dev>
In-Reply-To: <208605.patch.a0311e51077f@nixpkgs.nixlore.dev>
References: <208605@nixpkgs.nixlore.dev> <208605.patch.a0311e51077f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1125766049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -589,15 +592,17 @@ in
> [...]
>          RestrictRealtime = true;
>          RestrictSUIDSGID = true;
> +        RemoveIPC = true;
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @setuid @swap";
> +        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @memlock @mount @obsolete @privileged @resources @setuid" "setrlimit" ];

```suggestion
        SystemCallFilter = [ "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid" "setrlimit" ];
```

https://github.com/NixOS/nixpkgs/commit/93c1d370db28ad4573fb9890c90164ba55391ce7

https://github.com/NixOS/nixpkgs/pull/197472
