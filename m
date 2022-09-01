From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Strip ANSI escape sequences from gitlab-runner output
Date: Thu, 01 Sep 2022 12:42:30 +0000
Message-ID: <189263.c1234226793@nixpkgs.nixlore.dev>
In-Reply-To: <189263@nixpkgs.nixlore.dev>
References: <189263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189263#issuecomment-1234226793
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is not reproducible on nixos-unstable:
```bash
$ sudo CONFIG_FILE=/var/lib/gitlab-runner/.gitlab-runner/config.toml gitlab-runner list 2>&1 | grep 'Executor' | awk '{ print $1 }'
nix-nixos_hostname_1e2775f7436f
nix_hostname_37d12c1735c6
$ gitlab-runner -v
Version:      15.2.1
Git revision: v15.2.1
Git branch:   HEAD
GO version:   go1.18.5
Built:        unknown
OS/Arch:      linux/amd64
```
