From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 13 Feb 2023 09:31:47 +0000
Message-ID: <197547.rc1104199769@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1101973276@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1101973276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1104199769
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

I've tried that, and it doesn't really clean up anything, and is slightly worse because the raw module is still in scope while checking the module attributes. Dividing the work into smaller scopes is actually quite nice.
Maybe I'm refactoring wrong, in which I'll be happy to review a refactoring PR afterwards.
