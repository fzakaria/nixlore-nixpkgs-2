From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Mon, 07 Dec 2020 19:16:39 +0000
Message-ID: <105354.c740124086@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-740124086
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR is good to merge.  But I still think it's a good idea to move `nscd` to  before `sysinit.target` as system users should be resolveable after `sysinit.target` is reached and doing so solves race conditions during bootup.  (e.g. https://github.com/NixOS/nixpkgs/issues/106127)

We could add that patch in a separate PR or add it to this PR as well. I'm ok with either.
