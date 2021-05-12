From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Wed, 12 May 2021 19:52:52 +0000
Message-ID: <122633.c840054562@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-840054562
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It had some hooks in its `rebar.config` that were trying to write to `$REBAR_DEPS_DIR` (ie. `_build`). We could look into creating a `_build` directory for that, especially if this turns out to be a common pattern, but probably `lfe` is a bit special there? I updated the `rebar.config` patch to fix it
