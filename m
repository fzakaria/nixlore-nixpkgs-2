From: "queezle42" <queezle42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lirc: Set a writable lockdir
Date: Fri, 01 Oct 2021 01:33:34 +0000
Message-ID: <138548.c931824369@nixpkgs.nixlore.dev>
In-Reply-To: <138548@nixpkgs.nixlore.dev>
References: <138548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138548#issuecomment-931824369
X-GitHub-Login: queezle42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream configuration already uses a nonstandard path (lirc uses `/var/lock/lockdev` while according to the [FHS](https://refspecs.linuxfoundation.org/FHS_3.0/fhs/ch05s09.html) `/var/lock` should be used), so I think changing it should be ok.

This solution can also be easily replicated by non-NixOS users, but if I also wouldn't mind if we add a `lockdir`-override to the derivation.

Given that the lockdir [has](https://github.com/NixOS/nixpkgs/pull/138548#discussion_r718160761) to be set at compile time and the functionality is currently broken on NixOS I would like to move ahead with this change.
