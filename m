From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Thu, 28 Sep 2023 01:27:20 +0000
Message-ID: <256407.rc1339405791@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1337885955@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1337885955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1339405791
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

Fair, I think it would be nice for the first paragraph to be a brief explanation of what the option does, I like this:

```
The order of the sections in [](#opt-programs.rust-motd.settings).
By default they are ordered alphabetically.

[...]
```

After that could be more context.

But this is just a minor thing, I'm not gonna block on this :)
