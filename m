From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --flake <remote-flake-url> doesn't seem to work
Date: Mon, 22 Apr 2024 21:12:33 +0000
Message-ID: <165828.c2070961716@nixpkgs.nixlore.dev>
In-Reply-To: <165828@nixpkgs.nixlore.dev>
References: <165828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165828#issuecomment-2070961716
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Triaging)

Using the last suggestion that didn't work:

```
 $ nixos-rebuild --fast build --flake sourcehut:~eliasnaur/cattle#themachine -v
```

I was observing that this is building as expected.


Due to how the `hostname` is guesstimated in `nixos-rebuild`, I cannot test the initial invocation exactly:

 - https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L382-L393

But I can guesstimate that it now would work:

```
 $ nixos-rebuild --fast build --flake sourcehut:~eliasnaur/cattle
building the system configuration...
error: flake 'sourcehut:~eliasnaur/cattle' does not provide attribute 'packages.x86_64-linux.nixosConfigurations."frankgrimes".config.system.build.toplevel', 'legacyPackages.x86_64-linux.nixosConfigurations."frankgrimes".config.system.build.toplevel' or 'nixosConfigurations."frankgrimes".config.system.build.toplevel'
```

`frankgrimes` is the hostname of my machine. I'll note that importantly: it's not stating that the `input [...] is unsupported`.

* * *

I am tentatively closing this as "fixed". Though, @eliasnaur: please re-open if this is not accurate.
