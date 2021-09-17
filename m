From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nogroup fixes after #133166
Date: Fri, 17 Sep 2021 19:15:27 +0000
Message-ID: <138315.c922023246@nixpkgs.nixlore.dev>
In-Reply-To: <138315@nixpkgs.nixlore.dev>
References: <138315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138315#issuecomment-922023246
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My root filesystem (including /etc/passwd) is [wiped on each boot](https://grahamc.com/blog/erase-your-darlings), and NixOS's dynamic UID/GID assignment isn't deterministic. The `DynamicUser` option in systemd is better in this regard because it automatically sets the ownership of the service's `StateDirectory` (/var/lib/name), `CacheDirectory` (/var/cache/name), and a few other related paths before the it's started. The problem is that it's not easy to point those directories outside of the mandated paths (you can only change the `name` part of `/var/lib/name`) - Symlinks do not work, and bind mounts require more setup and do not interact well with mounts made later in the boot process.
