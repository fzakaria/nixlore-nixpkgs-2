From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: unpin go 1.17
Date: Wed, 03 Aug 2022 10:20:12 +0000
Message-ID: <184919.c1203760114@nixpkgs.nixlore.dev>
In-Reply-To: <184919@nixpkgs.nixlore.dev>
References: <184919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184919#issuecomment-1203760114
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you explain why this is superior to the version pin? The `0.9.4` release only guarantees Go compatibility up to `1.14`, see https://github.com/ahmetb/kubectx/blob/v0.9.4/go.mod#L3. So really we should pin the build to go `1.14` in a perfect world. Note that even master is only guaranteed to be compatible with `1.17` (https://github.com/ahmetb/kubectx/blob/master/go.mod#L3).

If we go the patch route, it should be upstreamed and then we can update the derivation to the new release.
