From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoxide: 0.4.3 -> 0.5.0
Date: Sat, 31 Oct 2020 02:01:38 +0000
Message-ID: <102180.rc515442726@nixpkgs.nixlore.dev>
In-Reply-To: <102180.rc515397127@nixpkgs.nixlore.dev>
References: <102180@nixpkgs.nixlore.dev> <102180.rc515397127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102180#discussion_r515442726
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zoxide/default.nix b/pkgs/tools/misc/zoxide/default.nix
> @@ -15,15 +23,27 @@ rustPlatform.buildRustPackage {
> [...]
>      repo = "zoxide";
>      rev = "v${version}";
> -    sha256 = "1ghdal6pqkp56rqawhj26ch1x4cvnjj032xz3626aiddqgn134zj";
> +    sha256 = "143lh94mw31pm9q7ib63h2k842g3h222mdabhf25hpb19lka2w5y";
>    };
>  
> +  # fish needs a writable HOME for whatever reason
> +  preCheck = "export HOME=$(mktemp -d)";

Fair enough. I don't expect this to be necessary, but you're right. Might as well.
