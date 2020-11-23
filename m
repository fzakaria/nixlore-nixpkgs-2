From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.15 -> 0.3.16
Date: Mon, 23 Nov 2020 10:23:29 +0000
Message-ID: <104553.rc528599518@nixpkgs.nixlore.dev>
In-Reply-To: <104553.rc528489393@nixpkgs.nixlore.dev>
References: <104553@nixpkgs.nixlore.dev> <104553.rc528489393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104553#discussion_r528599518
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -61,27 +57,26 @@ in {
> [...]
>  
>      environment.systemPackages = [ pkgs.pipewire ]
> -                                 ++ lib.optional cfg.jack.enable jack-libs
> -                                 ++ lib.optional cfg.pulse.enable pulse-libs;
> +                                 ++ lib.optional cfg.jack.enable jack-libs;
>  
> -    systemd.packages = [ pkgs.pipewire ];
> +    systemd.packages = [ pkgs.pipewire ] ++ lib.optional cfg.pulse.enable [ pkgs.pipewire.pulse ];

> the ++ operator expects a list item, not a list

Actually `++` expects a list but `optional` expects a single element and returns a list (see `lib/lists.nix`):
```
optional = cond: elem: if cond then [elem] else [];
optionals = cond: elems: if cond then elems else [];
```

Just FYI, the suggestion is still correct. Nice catch!
