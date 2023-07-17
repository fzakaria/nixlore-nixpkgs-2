From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gridcoin-research: init at 5.4.5.0
Date: Mon, 17 Jul 2023 16:45:45 +0000
Message-ID: <242002.rc1265638472@nixpkgs.nixlore.dev>
In-Reply-To: <242002.patch.76a0d0928d5d@nixpkgs.nixlore.dev>
References: <242002@nixpkgs.nixlore.dev> <242002.patch.76a0d0928d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242002#discussion_r1265638472
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36446,6 +36446,10 @@ with pkgs;
>  
>    go-exploitdb = callPackage ../tools/security/go-exploitdb { };
>  
> +  gridcoin-research = libsForQt5.callPackage ../applications/blockchains/gridcoin-research {
> +    boost = boost17x;

```suggestion
    boost = boost179;
```

`boost17x = throw "boost17x has been deprecated in favor of the latest version"; # Added 2023-07-13` 
https://github.com/nixos/nixpkgs/commit/315d1001133a8bd8d0f998a497f8bc4b8eb15012
> This also removes the boost17x and boost18x aliases. They suggested that the inner numbers 7 and 8 represent some kind of minor version, which is not the case.
