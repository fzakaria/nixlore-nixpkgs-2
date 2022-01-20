From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Document system.build.toplevel
Date: Thu, 20 Jan 2022 22:42:42 +0000
Message-ID: <155883.c1017991358@nixpkgs.nixlore.dev>
In-Reply-To: <155883@nixpkgs.nixlore.dev>
References: <155883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155883#issuecomment-1017991358
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this blocked on #146882? Submodule types can be merged IIRC so you should just be able to do
```nix
# nixos/modules/system/activation/top-level.nix
{
    system.build = mkOption {
      type = types.submoduleWith {
        modules = [{
          options.toplevel = mkOption { ... };
        }];
      };
    };
}
```

---
What do you mean by "`system.build.toplevel` isn't internal"?
