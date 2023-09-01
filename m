From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak can't access system fonts and icons
Date: Fri, 01 Sep 2023 20:41:19 +0000
Message-ID: <119433.c1703298098@nixpkgs.nixlore.dev>
In-Reply-To: <119433@nixpkgs.nixlore.dev>
References: <119433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119433#issuecomment-1703298098
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PgBiel I'm also experiencing this same issue; from what I see, this happens when the `icons` bind mountpoint tries to reference `config.system.path`, which fail to evaluate due to it trying to sort the `config.fileSystems` (couldn't debug why `/v` prefix makes it fail though). For me, it's hard to implement the workaround of renaming the key and adding `mountPoint` property, as most of my `/v` filesystems are `/var` folders mounted by `impermanence`'s `directories` option, which doesn't give an option to rename key and add the mount point.

Another very ugly, impure approach is to replace `config.system.path + "/share/icons"` with `/run/current-system/sw/share/icons`; notice this doesn't update upon new system activation, so one needs to remount icons manually if willing to reload that mountpoint, but it removes the `config.system.path` evaluation and fix the infinite recursion.
