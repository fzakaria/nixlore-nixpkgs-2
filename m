From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MultiMC package violates trademark requirements
Date: Thu, 29 Jul 2021 18:40:13 +0000
Message-ID: <131983.c889372747@nixpkgs.nixlore.dev>
In-Reply-To: <131983@nixpkgs.nixlore.dev>
References: <131983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131983#issuecomment-889372747
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not so sure this technically counts as redistribution (apart from Hydra caching) given Nix's package system doesn't require Nix to redistribute the actual source code, and just downloads it from GitHub. Regardless, I do have concerns about this package.

Minecraft is subject to frequent changes made by the developer, and sometimes these changes need to be implemented quickly to avoid a flood of users complaining that their launcher has suddenly broken. This package was updated only a month ago, and is already outdated, as the latest versions of the game require a newer version of Java.

Because of these frequent changes, the upstream binaries have an automatic updater, which allows things to be patched quickly when sudden changes are made. Source-based packages like this which have to disable the auto-updater prevent this from happening, and they usually don't get updated frequently enough to keep up with the constant changes necessary to keep this software working.

This is the main reason we prefer the branding to be changed. We don't want to support modified or outdated versions of the software. As far as I know work is actively being done to make it easier to change the branding at build time, but I think the ideal solution for most users who just want a package that always works is to do what I did on NixOS and just run the official binary releases in an FHS-compatible chroot, so they can be auto updated as normal.
