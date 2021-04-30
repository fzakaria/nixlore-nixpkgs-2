From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: update hardening settings
Date: Fri, 30 Apr 2021 16:19:40 +0000
Message-ID: <121222.c830206937@nixpkgs.nixlore.dev>
In-Reply-To: <121222@nixpkgs.nixlore.dev>
References: <121222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121222#issuecomment-830206937
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hesitated enabling `ProtectClock=` becaused it implies a `DeviceAllow=` whitelist, but that probably is not an issue.

I pushed a change enabling ProtectClock and reused your SystemCallFilter, with minor changes:
- @mount was a duplicate
- @clock is implied by ProtectClock
