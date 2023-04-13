From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to runpaths
Date: Thu, 13 Apr 2023 14:21:04 +0000
Message-ID: <225955.c1507059026@nixpkgs.nixlore.dev>
In-Reply-To: <225955@nixpkgs.nixlore.dev>
References: <225955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225955#issuecomment-1507059026
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, do I re-open this targeting staging?..

Yeah, we could target staging. Unfortunately I don't think that CUDA builds get much testing over there, so I'm not sure how much that would help relative to us carefully checking some important builds before merging into master. Or we could do both? Up to you!

> Assuming we start appending $ORIGIN, what happens when symlink we cuda libraries into another location? E.g. symlinkJoin, buildFHSUserEnv (/lib), and /run/opengl-driver/lib

Thinking more about this change, I'm slightly concerned about [this comment](https://github.com/NixOS/nixpkgs/issues/225240#issuecomment-1500878818). Are there any name clashes between `.so`s? If there are, I suppose symlinkJoin should be erroring out already? 

Also how do other packages handle `$ORIGIN` run paths  in Nixpkgs? It's a bit surprising to me that we're the first to run into this issue...
