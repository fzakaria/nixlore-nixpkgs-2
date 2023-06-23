From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromBittorrent: init
Date: Fri, 23 Jun 2023 08:29:36 +0000
Message-ID: <212930.r1494609354@nixpkgs.nixlore.dev>
In-Reply-To: <212930@nixpkgs.nixlore.dev>
References: <212930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212930#pullrequestreview-1494609354
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.  Suggestions below will:

- do the downloading into `$NIX_BUILD_TOP`, which is often on faster `tmpfs` storage.  We shouldn't write to `/nix/store` until we're done.
- move most of the activity out of the `kill.sh` script and into the builder

We should probably write tests ~and switch to `aria2c`~ but those can wait for a follow-up PR.
