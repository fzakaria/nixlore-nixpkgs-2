From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Thu, 04 Aug 2022 03:22:53 +0000
Message-ID: <185085.c1204710877@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1204710877
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In order to ensure the existence of `/run/initramfs`, I added a `systemd.mounts = ...` definition for it. I suppose this could have been a definition in `fileSystems` with `noauto`, but NixOS doesn't have any other implicit `fileSystems` definitions, so that seemed odd to me. I dunno if this is weirder or not.

I personally think this is cleaner since we let systemd handle mounting it along with the service.

Edit: I wrote this thinking that systemd wouldn't mount from fstab if needed, but I'm guessing it can since you wrote that?
