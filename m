From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/users-groups: move home dir creation to systemd tmpfiles
Date: Thu, 30 Mar 2023 22:22:34 +0000
Message-ID: <223932.r1366015548@nixpkgs.nixlore.dev>
In-Reply-To: <223932@nixpkgs.nixlore.dev>
References: <223932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223932#pullrequestreview-1366015548
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's great then! Assuming we can find some tests to pass (or make one), I like the look of this! Solves a noticeable problem that if there's a mountpoint between `/` and `$HOME`, the activation script doesn't create the directory correctly.

As a tangential addendum, I wonder if we could have the activation script generate a `systemd-sysusers` config file instead of doing what it does. I dunno if that would actually have much benefit, but it'd be interesting to look into.
