From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: should only warn about KVM on Linux
Date: Sun, 02 Jan 2022 17:12:08 +0000
Message-ID: <148305.c1003747114@nixpkgs.nixlore.dev>
In-Reply-To: <148305@nixpkgs.nixlore.dev>
References: <148305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148305#issuecomment-1003747114
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be better to not add the makeWrapper --run at all when !stdenv.isLinux — otherwise we're running a script we know ahead of time will do nothing.

You're right. I have fixed this now and made it so the runtime check for KVM only happens on Linux as well.

Unfortunately I cannot test this PR on Darwin.
