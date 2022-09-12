From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: remove nss from LD_LIBRARY_PATH
Date: Mon, 12 Sep 2022 12:57:30 +0000
Message-ID: <186603.c1243702774@nixpkgs.nixlore.dev>
In-Reply-To: <186603@nixpkgs.nixlore.dev>
References: <186603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186603#issuecomment-1243702774
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

Hmm, I wouldn't be entirely sure how you would check for all of those. 

I think the issue here is that the child process, firefox, ends up inheriting `LD_LIBRARY_PATH` (and with that `nss` now) from the parent, discord, right? 

I would say a good workaround for now would be just `patchelf`ing in the `nss` dependency only, as far as I know we haven't had any problems with the other dependencies recently so we might as well leave them be for now. If it isnt broken, dont fix it :)

 I believe that should fix the problem since firefox does not inherit `nss` anymore, and just falls back to its own which should be more portable across versions. That archieves the same thing as this PR does right now, but without removing the (potentially needed) dependency on `nss`.
