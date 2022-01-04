From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 20:42:52 +0000
Message-ID: <153211.c1005156093@nixpkgs.nixlore.dev>
In-Reply-To: <153211@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#issuecomment-1005156093
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't really see the point of the new files (I do see the point in a minimal module list however!) when I could just do this instead:
>
> ```nix
> {
>   eval = import <nixpkgs/lib/eval-config.nix> {
>     system = "";
>     modules = [ whatever ];
>   };
> }
> ```
The new function is specifically for working with a minimal module list, which you don't get out of `eval-config.nix`. Avoiding the `eval-config.nix` file altogether lets us bypass some legacy and keep things actually simple. For instance, it has logic to tell the specialisations module what the module list is supposed to be, and it reads from the process environment. Some of these things are either unnecessary, conceptually unsound in the new context or just a bad idea.
