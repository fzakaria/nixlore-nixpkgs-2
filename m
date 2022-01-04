From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] [staging] fetchFromGitHub: name source with content intristic to the value
Date: Tue, 04 Jan 2022 17:37:06 +0000
Message-ID: <153386.c1005029931@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386#issuecomment-1005029931
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The contents don't change, but the store path does. You don't get deduplication if the store path is different (except for NARs in binary caches).

Sure, but for most users, they won't be downloading src FODs while tracking nixpkgs channels. And the deduplication at the NAR level just means that there has be a one-time scan for fetchFromGitHub FODs to determine the new store path.

autoOptimise also mitigates this, as it should deduplicate completely with an older reference.
