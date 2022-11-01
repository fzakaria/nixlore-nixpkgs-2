From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-unit-options: document correct wantedBy default for user units
Date: Tue, 01 Nov 2022 22:45:48 +0000
Message-ID: <199007.rc1010970135@nixpkgs.nixlore.dev>
In-Reply-To: <199007.patch.8ba82cc62233@nixpkgs.nixlore.dev>
References: <199007@nixpkgs.nixlore.dev> <199007.patch.8ba82cc62233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199007#discussion_r1010970135
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
> @@ -68,27 +68,27 @@ in rec {
> [...]
> -        such a process is stateful and thus contrary to the design of
> -        NixOS, setting this option instead causes the equivalent
> -        inverse `.wants` symlink to be present,
> -        establishing the same desired relationship in a stateless way.
> +        Units that want (i.e. depend on) this unit. The default method for
> +        starting a unit by default at boot time is to set this option to
> +        '["multi-user.target"]' for system services. Likewise for user units
> +        (`systemd.user.<name>.*`) set it to `["default.target" ]` to make a unit

```suggestion
        (`systemd.user.<name>.*`) set it to `["default.target"]` to make a unit
```
