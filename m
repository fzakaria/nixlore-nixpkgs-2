From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.14.6 -> 1.18.1
Date: Tue, 26 Oct 2021 13:42:03 +0000
Message-ID: <141148.c951953064@nixpkgs.nixlore.dev>
In-Reply-To: <141148@nixpkgs.nixlore.dev>
References: <141148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141148#issuecomment-951953064
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tailscale` built well for me using `go_1_17` on linux (and I only use linux hosts so no dariwn issues for me `pkgs.nur.repos.j-k.tailscale`).
I tried writing a patch so we could build it on `1.16` but it looks like a PITA and it would miss out on the performance improvements (https://github.com/tailscale/tailscale/blob/main/metrics/fds_linux.go#L66-L81 https://github.com/tailscale/tailscale/pull/2785)

https://github.com/06kellyjac/nur-packages/blob/master/pkgs/tailscale/default.nix

I guess we just need to wait for `buildGo117Module` to be given the green light
