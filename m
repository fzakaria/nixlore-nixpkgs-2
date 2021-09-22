From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Wed, 22 Sep 2021 13:05:02 +0000
Message-ID: <138741.c924910338@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-924910338
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the real‐time scheduling policies and classes as well as the `daemonCPUSchedPriority` option which is only used by the real‐time policies.

I also wonder if `batch` would be a better default for the CPU scheduling policy than `other`, preferring throughput over responsiveness for the nix-daemon and its build jobs. But maybe that’s a change for another PR with a separate discussion.
