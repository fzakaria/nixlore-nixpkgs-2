From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Wed, 05 Apr 2023 13:22:50 +0000
Message-ID: <219778.rc1158514407@nixpkgs.nixlore.dev>
In-Reply-To: <219778.rc1153629069@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev> <219778.rc1153629069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#discussion_r1158514407
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
> @@ -231,16 +232,17 @@ let
> [...]
> -        if cudaSupport then
> -          "sha256-n8wo+hD9ZYO1SsJKgyJzUmjRlsz45WT6tt5ZLleGvGY="
> -        else {
> -          x86_64-linux = "sha256-A0A18kxgGNGHNQ67ZPUzh3Yq2LEcRV7CqR9EfP80NQk=";
> -          aarch64-linux = "sha256-mU2jzuDu89jVmaG/M5bA3jSd7n7lDi+h8sdhs1z8p1A=";
> -          x86_64-darwin = "sha256-9nNTpetvjyipD/l8vKlregl1j/OnZKAcOCoZQeRBvts=";
> -          aarch64-darwin = "sha256-dOGUsdFImeOLcZ3VtgrNnd8A/HgIs/LYuH9GQV7A+78=";
> -        }.${stdenv.system} or (throw "unsupported system ${stdenv.system}");

No objections on my end, I'm progressing with my work to make the hashes match so I'll come back and fix up the hashes later. Marking broken with a comment explaining why (even if it's just that updating the hashes for all systems is too hard) is good, because then I'll remember to check whether they're working when I do that, otherwise I might forget whether they're broken because of other reasons anyway.
