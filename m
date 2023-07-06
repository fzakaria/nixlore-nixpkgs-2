From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Thu, 06 Jul 2023 13:27:28 +0000
Message-ID: <241314.c1623683473@nixpkgs.nixlore.dev>
In-Reply-To: <241314@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#issuecomment-1623683473
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What was the reasoning and benefit behind removing the top level package and embedding the callPackage inside the module? Overriding the package or its attributes is now much more awkward. With my proposed changes it would have been:

```
virtualisation.lxd.ui.package = pkgs.lxd-ui.overrideAttrs (_: {});
```

but with these new changes it is now

```
systemd.services.lxd.environment.LXD_UI = (pkgs.callPackage path/to/pkgs/tools/admin/lxd/ui.nix {}).overrideAttrs (_: {});
```

I'm also not sure, but will the package get cached if its only call is embedded inside a module?
