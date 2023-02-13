From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] module system: Improve error messages around faulty imports
Date: Mon, 13 Feb 2023 13:47:10 +0000
Message-ID: <197547.rc1104492842@nixpkgs.nixlore.dev>
In-Reply-To: <197547.rc1101973276@nixpkgs.nixlore.dev>
References: <197547@nixpkgs.nixlore.dev> <197547.rc1101973276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197547#discussion_r1104492842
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

> the raw module is still in scope

Good point. Maybe something like this would be nicer though:

```nix
loadModule = lib.flip lib.pipe [
  (m: ...)
  (m: ...)
]
```

Anyways, I think it's fine as-is for now
