From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: add WORK_PATH to config, fix 1.20
Date: Sun, 23 Jul 2023 09:13:29 +0000
Message-ID: <241497.c1646789236@nixpkgs.nixlore.dev>
In-Reply-To: <241497@nixpkgs.nixlore.dev>
References: <241497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241497#issuecomment-1646789236
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume you are using Forgejo via `services.gitea.packages` and your systemd service is restarting every 90 seconds?

If so, the commit in question (b61919e5e0b4a6ad12eededfee4af703a9182c4e) has been reverted in #244843 and should land in `nixos-unstable-small` and `nixos-unstable` shortly, which _should_ solves this.
See https://nixpk.gs/pr-tracker.html?pr=244843
and https://github.com/NixOS/nixpkgs/pull/243883#issuecomment-1646589753

Also, on a related note:
Forgejo will split out of `nixos/gitea` (a new `services.forgejo`) soon, which hopefully prevents such issues in the future.
See #244866
