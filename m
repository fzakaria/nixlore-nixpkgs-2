From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update bcachefs, fix build in hydra
Date: Thu, 10 Sep 2020 16:57:26 +0000
Message-ID: <97599.c690506564@nixpkgs.nixlore.dev>
In-Reply-To: <97599@nixpkgs.nixlore.dev>
References: <97599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97599#issuecomment-690506564
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was mainly a problem on following upstream too closely since there isn't really any set tags for a "stable" release. I don't think it was really a filesystem issue, but the integration of `bcachefs` and `bcachefs-tools` were often not in sync (or at least not when I corrupted some node/journal). And it wasn't possible to downgrade because the tree version was upgraded and thus the previous version was incompatible. The last issue I was dealing with was due to some deadlock under a high cpu load which looks like was fixed some time ago but I stopped using it around that time since I kept crashing to the point where I couldn't compile a kernel.
