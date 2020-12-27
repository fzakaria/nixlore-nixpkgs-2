From: "DarthPJB" <DarthPJB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Per-user packages fail to install with altered user.name
Date: Sun, 27 Dec 2020 19:34:43 +0000
Message-ID: <107353.c751507508@nixpkgs.nixlore.dev>
In-Reply-To: <107353@nixpkgs.nixlore.dev>
References: <107353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107353#issuecomment-751507508
X-GitHub-Login: DarthPJB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having difficulty unfortunately;

```
    environment.etc = (mapAttrs' (name: { packages, ... }: {
      name = "profiles/per-user/${user.name}";
```
This line is resolving user.name as 'Foo' rather than 'Bar' (as per my previous example)
```
    environment.profiles = [ "$HOME/.nix-profile" ]
      ++ map (user: "/etc/profiles/per-user/${user.name}")
      (builtins.attrValues cfg.users);
```
This line below resolves as 'Bar' (the correct result)

I've just learnt the correct process to use nix repl to query the state of these variables, which is much better than nixos-rebuilding every time :smile:
