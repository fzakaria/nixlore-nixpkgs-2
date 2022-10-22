From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make escapeSystemdPath implement the correct systemd escaping algorithm
Date: Sat, 22 Oct 2022 06:34:36 +0000
Message-ID: <177273.c1287646702@nixpkgs.nixlore.dev>
In-Reply-To: <177273@nixpkgs.nixlore.dev>
References: <177273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177273#issuecomment-1287646702
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this happens only when evaluating on Darwin but not on linux it's probably a discrepancy between the glicxx and libcxx implem of std::regex in nix. I don't have a darwin system to investigate further, could you do it as you seem to have both kinds of systems, @zowoq ?

22 oct. 2022 02:49:17 zowoq ***@***.***>:

> *nix-build -A nixosTests.simple --max-jobs 0 --eval-store auto --store ssh-ng://**** --system x86_64-linux
> error: invalid regular expression ''
> 
>        at /Users/zowoq/src/nixpkgs/lib/strings.nix:540:51:
> 
>           539|       s = builtins.unsafeDiscardStringContext _s;
>           540|       splits = builtins.filter builtins.isString (builtins.split (escapeRegex sep) s);
>              |                                                   ^
>           541|     in
> (use '--show-trace' to show detailed location information)
> *
> Only seems to be a problem when running nixosTests remotely? Works again after reverting 3251123[https://github.com/NixOS/nixpkgs/commit/3251123a779636d6883032f158ff99ebe98c0da4].
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/177273#issuecomment-1287562800], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ADADGA5TE4MX7KLM2FEUGJDWEM2YJANCNFSM5YP4G32Q].
> You are receiving this because you modified the open/close state.[Image de pistage][https://github.com/notifications/beacon/ADADGA3IR2CHNXZM7D3FT43WEM2YJA5CNFSM5YP4G322YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOJS7KMMA.gif]
>
