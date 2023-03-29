From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.HoTT: 8.16 -> 8.17
Date: Wed, 29 Mar 2023 21:00:20 +0000
Message-ID: <223765.rc1152480170@nixpkgs.nixlore.dev>
In-Reply-To: <223765.rc1152470490@nixpkgs.nixlore.dev>
References: <223765@nixpkgs.nixlore.dev> <223765.rc1152470490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223765#discussion_r1152480170
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/HoTT/default.nix b/pkgs/development/coq-modules/HoTT/default.nix
> @@ -1,25 +1,48 @@
> [...]
>    release."8.14".sha256 = "sha256-7kXk2pmYsTNodHA+Qts3BoMsewvzmCbYvxw9Sgwyvq0=";
> +  release."8.15".sha256 = "sha256-JfeiRZVnrjn3SQ87y6dj9DWNwCzrkK3HBogeZARUn9g=";
> +  release."8.16".sha256 = "sha256-xcEbz4ZQ+U7mb0SEJopaczfoRc2GSgF2BGzUSWI0/HY=";
> +  release."8.17".sha256 = "sha256-GjTUpzL9UzJm4C2ilCaYEufLG3hcj7rJPc5Op+OMal8=";
> +
> +  # 8.17 and onwards uses dune
> +  opam-name = "coq-hott";
> +  useDune = lib.versions.isEq "8.17" coq.coq-version;

Ah I see what you mean. I was going to put a range originally but this didn't make sense so I changed it to isEq. I've now changed it to isLe.
