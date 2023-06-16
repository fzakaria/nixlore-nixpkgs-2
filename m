From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bug: "coreutils" options not recognized for "du" and "ls" --block-size command
Date: Fri, 16 Jun 2023 14:12:09 +0000
Message-ID: <237975.c1594749054@nixpkgs.nixlore.dev>
In-Reply-To: <237975@nixpkgs.nixlore.dev>
References: <237975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237975#issuecomment-1594749054
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` adds stdenv to the environment, which includes `coreutils`. The issue seems to be that you have `busybox` in your environment, which doesn't support `--block-size`, do you happen to have that in your `environment.systemPackages`?
