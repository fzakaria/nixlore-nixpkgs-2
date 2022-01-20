From: "aither64" <aither64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build container with init script
Date: Thu, 20 Jan 2022 21:16:56 +0000
Message-ID: <155839.c1017935288@nixpkgs.nixlore.dev>
In-Reply-To: <155839@nixpkgs.nixlore.dev>
References: <155839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155839#issuecomment-1017935288
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't fully understand all these changes, but yes, I would say that `boot.loader.initScript` (and `system.build.installBootLoader`) is needed when NixOS is in a container. I mean a container run e.g. by LXC, which is what we do on vpsAdminOS. We don't know what is inside the container and depend on it having `/sbin/init`. I think `mkDefault` on `installBootLoader` would work.
