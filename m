From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sat, 17 Jul 2021 08:40:45 +0000
Message-ID: <128749.c881858447@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-881858447
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I expect this fetcher to be implementable as a non-fixed output recursive derivation that
> 
>     1. takes a `fetchurl`ed lock file as an input
> 
>     2. fetches the modules using `fetchurl` during the build
> 
>     3. creates a link farm in `$out`

The algorithm you are describing is effectively import-from-derivation. It is not a good idea to implement it this way because this would force a nix eval process to download all node packages just to evaluate nixpkgs. This is slow and takes a lot of disk space and moves computational work from builder to evaluator (bad for how Nix CIs currently work).
Correct me if I am wrong.
