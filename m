From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Thu, 09 Feb 2023 20:15:01 +0000
Message-ID: <197547.rc1101973276@nixpkgs.nixlore.dev>
In-Reply-To: <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.patch.eab660d91e5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1101973276
X-GitHub-Login: infinisil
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

I think it's cleaner to use `let in` bindings in e.g. `loadModule` instead of wrapping with another function call here. This way all the processing is together and not split apart. I think functions should only be used when they have more than one use.
