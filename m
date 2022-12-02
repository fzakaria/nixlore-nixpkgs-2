From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/strings: simplify `splitString`
Date: Fri, 02 Dec 2022 15:52:35 +0000
Message-ID: <204087.r1202708703@nixpkgs.nixlore.dev>
In-Reply-To: <204087@nixpkgs.nixlore.dev>
References: <204087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204087#pullrequestreview-1202708703
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh neat, I wasn't aware that this wouldn't have been necessary for so long already. I briefly confirmed that the minimum nix version for nixpkgs still works, can confirm:

```
❯ cat lib/minver.nix
# Expose the minimum required version for evaluating Nixpkgs
"2.3"
❯ nix-build -A nix_2_3
/nix/store/39kjf7x0m3m80iggn88z9qpd8vxp44ga-nix-2.3.16
❯ result/bin/nix repl .
warning: unknown setting 'experimental-features'
Welcome to Nix version 2.3.16. Type :? for help.

Loading '.'...
Added 17779 variables.

nix-repl> lib.splitString "/" hello
[ "" "nix" "store" "g2m8kfw7kpgpph05v2fxcx4d5an09hl3-hello-2.12.1" ]
```

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
