From: "W1M0R" <W1M0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ansible broken due to cffi package mismatch
Date: Thu, 18 Nov 2021 09:25:00 +0000
Message-ID: <138715.c972684134@nixpkgs.nixlore.dev>
In-Reply-To: <138715@nixpkgs.nixlore.dev>
References: <138715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138715#issuecomment-972684134
X-GitHub-Login: W1M0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else experience this (or similar cffi mismatch issues), the solution for me was to ensure that all python packages and applications imported from nix, should come from the same nix channel.

I experienced this issue when I sourced `pgcli` (a python application) from a stable channel and `ansible`  from the unstable channel within the same `shell.nix` file. They introduced different python environments into the nix shell, causing the mismatch to occur. When I changed `pgcli` to also come from the same channel as `ansible`, the issue was resolved.
