From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos: turn vmWithBootLoader into option (`nixos-rebuild build-vm`)
Date: Fri, 21 Jan 2022 16:19:36 +0000
Message-ID: <151082.c1018657419@nixpkgs.nixlore.dev>
In-Reply-To: <151082@nixpkgs.nixlore.dev>
References: <151082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151082#issuecomment-1018657419
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I greatly appreciate the change and am in favor of its spirit but the fallout needs to be reduced IMO.

This broke my VM detection and made my *regular configs* have VM settings. This could have devastating effects and implications.

```Nix
builtins.hasAttr "vm" config.system.build
```

I'm not sure what other mechanisms there were but I'd prefer they stayed in-tact (with a deprecation notice) and only broke once the new mechanism has reached a stable release. Is that possible?
