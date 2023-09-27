From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/rust-motd: allow ordering sections
Date: Wed, 27 Sep 2023 10:31:40 +0000
Message-ID: <256407.rc1338404612@nixpkgs.nixlore.dev>
In-Reply-To: <256407.rc1337885955@nixpkgs.nixlore.dev>
References: <256407@nixpkgs.nixlore.dev> <256407.rc1337885955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256407#discussion_r1338404612
X-GitHub-Login: Ma27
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

> I think this should be worded a bit more like a feature

The first question people who don't know about how Nix orders attribute-sets internally will ask is "why"? I'm pretty sure that in this case it's pretty counter-intuitive that `{ uptime = {}; banner = {}; }` doesn't result in

```toml
[uptime]
# ...
[banner]
# ...
```

if you don't know enough about how the Nix language works.

So while I agree that depending on the (apparently undefined) ordering of sections in TOML isn't very nice, I see this mostly as a workaround because of Nix's internals in this regard.
