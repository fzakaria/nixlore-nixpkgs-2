From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib: Add attrsets.mainProgram
Date: Mon, 24 Jan 2022 11:53:43 +0000
Message-ID: <138418.c1020019251@nixpkgs.nixlore.dev>
In-Reply-To: <138418@nixpkgs.nixlore.dev>
References: <138418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138418#issuecomment-1020019251
X-GitHub-Login: adrian-gierakowski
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
> 
> Also `nativeBuildInputs` exists and should be used because it makes cross compilation work. Of course that doesn't always apply, but it is noteworthy.

I've been using the same approach via a helper function which takes a derivation and adds `passthru.defaultBinPath` to it. I'd love to see this become a standard in nixpkgs
