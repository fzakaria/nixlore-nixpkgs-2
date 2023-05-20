From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lisp-modules.facts: use backup url
Date: Sat, 20 May 2023 14:55:59 +0000
Message-ID: <232203.c1555929749@nixpkgs.nixlore.dev>
In-Reply-To: <232203@nixpkgs.nixlore.dev>
References: <232203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232203#issuecomment-1555929749
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, this part is really the problem I think.  Hydra didn't create a new job for the package, because hashes of all inputs are the same: https://hydra.nixos.org/build/219752603/evals
... and thus we're just restarting the old build.
