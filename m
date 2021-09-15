From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Wed, 15 Sep 2021 05:26:20 +0000
Message-ID: <127790.c919711009@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-919711009
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would "conserving" dropped packages be OK? Basically, keep the last version that we hashed even if it is removed from CRAN? I think that would be simple to implement in `generate-R-packages`.

I'm not in favour of keeping packages around if they're not available upstream anymore, and hydra shouldn't test them either. We could keep the entry and mark it somehow as deprecated (or use meta.broken?) so it doesn't build.
