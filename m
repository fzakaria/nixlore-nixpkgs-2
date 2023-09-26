From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Tue, 26 Sep 2023 23:52:59 +0000
Message-ID: <256407.rc1337885955@nixpkgs.nixlore.dev>
In-Reply-To: <256407.patch.57de6a855001@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.patch.57de6a855001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1337885955
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rust-motd.nix b/nixos/modules/programs/rust-motd.nix
> @@ -27,10 +55,43 @@ in {
> [...]
> +          order = [
> +            "uptime"
> +            "banner"
> +          ];
> +        }
> +        ```
> +
> +        makes sure that `uptime` is placed before `banner` in the motd.

I think this should be worded a bit more like a feature. To keep it simple, I'd be fine with just this in the docs:
```suggestion
        The order of the sections in [](#opt-programs.rust-motd.settings).
        By default they are ordered alphabetically.
```

I'd put the other parts in a code comment above the option definition.
