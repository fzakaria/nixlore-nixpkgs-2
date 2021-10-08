From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: darwin: disable hanging test completion
Date: Fri, 08 Oct 2021 14:56:07 +0000
Message-ID: <140970.c938707531@nixpkgs.nixlore.dev>
In-Reply-To: <140970@nixpkgs.nixlore.dev>
References: <140970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140970#issuecomment-938707531
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tracked the failure to the `t6300-for-each-ref  'create signed tags'`
The test I disabled was the last to run but not the one that was blocking. In the logs there is actually a `fatal` with `signed-empty` and `signed-long` https://github.com/git/git/blob/8463beaeb69fe0b7f651065813def4aa6827cd5d/t/t6300-for-each-ref.sh#L683
I am running the build a couple times more to make sure this is the actual culprit. Will update soon.
(I can't figure out why the failure is not "loud" and why it just hangs.)
