From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Sun, 13 Mar 2022 22:47:01 +0000
Message-ID: <163924.c1066198019@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#issuecomment-1066198019
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> None of the other setup hook derivations (i.e. fixDarwinDylibNames, but it won't fail on Linux anyway) do it 

If you see a value in modifying derivations to not use autoPatchelfHook on darwin, then it must fail loudly when not fixed otherwise it will bitrot.

> Works but maybe there's a better way?

The way you found look good enough to me, but modifying makeSetupHook to optionally take meta as argument would be better.
