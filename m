From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Mon, 17 Aug 2020 12:01:37 +0000
Message-ID: <92106.c674839918@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-674839918
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@meck This is an error of my part, sorry. I did asked myself whether or not to add `/etc/resolv.conf` to the `BindReadOnlyPaths=`, but eventually forgot about it because it was working without it for me. Actually more files should be added, as hinted by AppArmor's [abstractions/nameservice](https://gitlab.com/apparmor/apparmor/blob/82fc0b823934d762f3af9ecfdb0535c917343c1f/profiles/apparmor.d/abstractions/nameservice) so I guess it would be better to expose all `/etc` and let such fine-grained ACL job to tools like AppArmor. I'm also concerned that not exposing all `/etc` could break usual things done in `script-torrent-done-filename`.
