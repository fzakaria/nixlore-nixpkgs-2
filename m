From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Thu, 22 Sep 2022 13:50:17 +0000
Message-ID: <192197.c1255054364@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1255054364
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good idea. Systemd is an init system, that's *way* removed from an intrinsic property of the platform.

What we should instead have is something that works for any package, like
```nix
systemdSupport ? systemd.meta.canBuild
```
indeed, we used to have something like that. Not sure why it was removed.
