From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Wed, 01 Dec 2021 17:18:16 +0000
Message-ID: <138418.c983857674@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-983857674
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd prefer `mainProgram` to be a recursively defined `passthru` attribute that already includes the correct output path. Requires #119942. It'd look like
> 
> ```
> passthru.mainProgram = "${self}/bin/main";
> ```
> 
> and
> 
> ```nix
> runCommand "greeting-text" { } ''
>   ${hello.mainProgram} >$out
> ''
> ```
> 
> No function required.

I really like this, but we don't even need it to be this verbose. Support for this can be embedded into the `mkDerivation` function itself, such that it automatically sets `passthru.mainProgram = "${self}/bin/${meta.mainProgram}"`

Since then there would be both `bash.mainProgram` and `bash.meta.mainProgram`, we should probably rename one of them so it's not confusing. E.g. we could call the latter `meta.mainProgramName` instead.
