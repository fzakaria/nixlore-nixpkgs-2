From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memorado: init at 0.3
Date: Thu, 06 Jun 2024 10:58:52 +0000
Message-ID: <242804.c2152019903@nixpkgs.nixlore.dev>
In-Reply-To: <242804@nixpkgs.nixlore.dev>
References: <242804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242804#issuecomment-2152019903
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > python3.withPackages (pp: [ pp.pygobject3 ])
> 
> No luck with this :(

I think the `python3` with `pygobject3` is being shadowed by the plain `python3` in `nativeBuildInputs`. It should be enough to have `(python3.withPackages (pp: [ pp.pygobject3 ]))` listed in only `buildInputs` and no other python listed anywhere else.
