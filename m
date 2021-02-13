From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Sat, 13 Feb 2021 16:28:13 +0000
Message-ID: <112891.c778641303@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-778641303
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp @erikarvstedt  I raised exactly the same concern. So if we have no mutable folder to store systemd units in, then managing systemd units is a purely Nix-driven approach. Of course, for most use cases this is not a problem -- since most people deploy from a `configuration.nix` file anyways.

However, I also tend to sometimes use a mutable systemd folder for development projects. For example, in a project that ships with a systemd unit file, it is convenient to test it locally by putting it in that folder. (I typically want to use a systemd file directly, not deploy it from a Nix expression)

With the removal of that folder, managing persistent systemd units is something you can only do by deploying Nix packages (either as part of a the global Nix profile or in a `configuration.nix`).

@flokli `/run/systemd/system` is not a good alternative, because unit files are not stored in that folder persistently. After a reboot, the content of this directory is wiped. Before I knew of the existence of the `systemd-mutable` folder (Eelco has added this to the patch for his own testing purposes), I was using the `/run/systemd/system` folder instead, but it was not very practical.

@arianvp @flokli An alternative to the mutable folder is making the ordinary `/etc/systemd/system` location not a symlink to a Nix profile, but a mutable directory in which you can put custom files as well, e.g. by creating symlinks for each NixOS provided unit. In very old releases of NixOS (roughly late 2012, this is exactly how we used to manage that folder. I don't know the reason why that was changed). Then you also support both use cases, without the need to patch systemd.
