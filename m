From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Stash-bin: Init at 0.18.0
Date: Sat, 14 Jan 2023 08:55:51 +0000
Message-ID: <210307.rc1070238299@nixpkgs.nixlore.dev>
In-Reply-To: <210307.rc1069329292@nixpkgs.nixlore.dev>
References: <210307@nixpkgs.nixlore.dev> <210307.rc1069329292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210307#discussion_r1070238299
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/stash.nix b/nixos/modules/services/misc/stash.nix
> @@ -0,0 +1,133 @@
> [...]
> +        scriptArgs = "--nobrowser";
> +
> +        serviceConfig = {
> +          Type = "simple";
> +          Restart = "on-failure";
> +          # User and group
> +          User = cfg.user;
> +          Group = cfg.group;

you can totally just set `HOME` if that's what the program needs. systemd puts its `StateDirectory`, `RuntimeDirectory` etc in predictable locations (see eg the [systemd.exec manpage](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=)), so conceivably you could use something like
```nix
systemd.services.stash = {
  environment.HOME = "/var/lib/stash"; # or better yet, "%S/stash"
  serviceConfig = {
    DynamicUser = true;
    StateDirectory = "stash";
  };
};
```
to get the effect of a static user with a set home directory. (some testing is obviously needed to find unexpected interactions, and maybe DynamicUser won't work here at all. but it's always good to try it out!)
