From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Wed, 02 Mar 2022 16:46:12 +0000
Message-ID: <160782.c1057142565@nixpkgs.nixlore.dev>
In-Reply-To: <160782@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#issuecomment-1057142565
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that ofborg does not build it because it is nofree. In the [ofborg log](https://logs.nix.ci/?key=nixos/nixpkgs.160782&attempt_id=1eb74936-a1fc-4d8f-a3fe-3be078b079e7):
> 
> ```
> Cannot nix-instantiate `rustdesk' because:
> error: while evaluating the attribute 'postInstall' of the derivation 'rustdesk-1.1.8' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/stdenv/generic/make-derivation.nix:205:7:
> while evaluating the attribute 'handled' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/stdenv/generic/check-meta.nix:307:7:
> while evaluating 'handleEvalIssue' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/stdenv/generic/check-meta.nix:195:38, called from /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/stdenv/generic/check-meta.nix:308:14:
> Package ‘libsciter-4.4.8.23-bis’ in /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/ofborg-evaluator-0/pkgs/development/libraries/libsciter/default.nix:40 has an unfree license (‘unfree’), refusing to evaluate.
> ```
> 
> I have tried `--eval local` in `nixpkgs-review` so that it ignores ofborg but then `rustdesk` does not appear in the list of packages built:
> 
> Result of `nixpkgs-review pr 160782 --eval local` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages built:
> I don't really know what can be the cause...

Huh, that's very strange. I'm not really sure what would cause this, `nixpkgs-review` should definitly be able to see/compile nonfree programs. When I ran it, it seems rustdesk was marked as broken which is also strange to me. Maybe @SuperSandro2000 knows why this could happen?

Also, would you mind squashing the extra commits to rustdesk?
