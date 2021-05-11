From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Tue, 11 May 2021 17:42:38 +0000
Message-ID: <121222.c838892509@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-838892509
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is an variant to try to collect all system filters - [Securing systemd services with seccomp profiles](https://prefetch.net/blog/2017/11/27/securing-systemd-services-with-seccomp-profiles/)

Mentions neither ipc nor pipe, so I think we're good.

You can certainly try to minimize the `SystemCallFilter`, but creating the seccomp profile by logging used syscalls requires you to iterate all of nginx' features, so that doesn't sound very feasible given the broad featureset of nginx. I think we are better off with these groups honestly.
