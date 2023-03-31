From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Fri, 31 Mar 2023 09:10:30 +0000
Message-ID: <197547.rc1154229963@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1101973276@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1101973276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1154229963
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -397,7 +426,7 @@ rec {
>            };
>          in parentFile: parentKey: initialModules: args: collectResults (imap1 (n: x:
>            let
> -            module = loadModule args parentFile "${parentKey}:anon-${toString n}" x;
> +            module = checkModule (loadModule args parentFile "${parentKey}:anon-${toString n}" x);

Leaving as is, as I suspect that `lib.pipe` will increase allocations and function calls.
