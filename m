From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.discordpy is broken
Date: Fri, 07 Jan 2022 21:58:47 +0000
Message-ID: <153897.c1007769544@nixpkgs.nixlore.dev>
In-Reply-To: <153897@nixpkgs.nixlore.dev>
References: <153897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153897#issuecomment-1007769544
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 - channels(root): `"nixos-21.05.3980.f0869b1a2c0, nixos-hardware, nixos-unstable-21.11pre325810.2deb07f3ac4, taxi"`
```

I see you have more than one nixpkgs channel, but probably not the issue.

This seems to be fixed on unstable
```
[13:56:54] jon@nixos ~/projects/nixpkgs (nixos-unstable)
$ nix-build -A python3Packages.discordpy
/nix/store/4av0kww0qv9kqf4s271iccrvzkymdf0j-python3.9-discord.py-1.7.3
```

Looks like 2dbcf92154f32989374dd1167b46c57e3e3750fc needs to be backported for 21.11
