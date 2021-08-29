From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Optimize pipe, showWarnings and toHexString
Date: Sun, 29 Aug 2021 21:35:41 +0000
Message-ID: <135840.rc698074170@nixpkgs.nixlore.dev>
In-Reply-To: <135840.patch.d8b41b91cbe6@nixpkgs.nixlore.dev>
References: <135840@nixpkgs.nixlore.dev> <135840.patch.d8b41b91cbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135840#discussion_r698074170
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -355,21 +353,8 @@ rec {
> [...]
> -            "13" = "D";
> -            "14" = "E";
> -            "15" = "F";
> -          }.${toString d};
> -    in
> -      lib.concatMapStrings toHexDigit (toBaseDigits 16 i);
> +    lib.concatMapStrings
> +      (builtins.elemAt [ "0" "1" "2" "3" "4" "5" "6" "7" "8" "9" "A" "B" "C" "D" "E" "F" ]) (toBaseDigits 16 i);

You could remove the selects (`.`) by adding these to a `let inherit` at the top. That replaces binary search by some pointer arithmetic: following pointers up the env stack and a final index to the definition.
