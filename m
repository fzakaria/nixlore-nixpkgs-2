From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proxychains{,-ng}: install default config
Date: Fri, 23 Sep 2022 16:31:33 +0000
Message-ID: <172896.c1256423464@nixpkgs.nixlore.dev>
In-Reply-To: <172896@nixpkgs.nixlore.dev>
References: <172896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172896#issuecomment-1256423464
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digged a little bit into the code. Now I think the better way is to patch the code, swapping `priority 4` and `priority 5` in https://github.com/haad/proxychains/blob/1f04b93d350ce51ea3c791ca88e166a4ada85165/src/common.c#L40-L48. This way is better because it respects configurations in `~/.proxychains/proxychains.conf` on multi-user stations.
