From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: nixos/borgbackup: run as DynamicUser
Date: Sun, 25 Apr 2021 15:50:52 +0000
Message-ID: <120571.c826346000@nixpkgs.nixlore.dev>
In-Reply-To: <120571@nixpkgs.nixlore.dev>
References: <120571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120571#issuecomment-826346000
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{
  userHome = if (isNull cfg.user) then "/var/lib/borgbackup" else config.users.users.${cfg.user}.home;
}
```

How can I rewrite this to work, when `${cfg.user}` is null? And is there a reference for the full path of the `StateDirectory` I can use?

> while evaluating the attribute 'users.users."${(cfg).user}".home' at undefined position:
> value is null while a string was expected
