From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 2.0.0 -> 2.1.0
Date: Tue, 05 Jan 2021 08:30:40 +0000
Message-ID: <108458.rc551783422@nixpkgs.nixlore.dev>
In-Reply-To: <108458.patch.fc2b28824a0e@nixpkgs.nixlore.dev>
References: <108458@nixpkgs.nixlore.dev> <108458.patch.fc2b28824a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108458#discussion_r551783422
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/gdu/default.nix b/pkgs/tools/system/gdu/default.nix
> @@ -5,17 +5,19 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0239ppiilr8d43z9v27c9h7b5xkj2n9aacpf5a0h3rz4j0dkcwf7";
> +    sha256 = "0gk36z8xzj7blwzs080fqsz76hn56c89xcsyil6n5cfkbyf85c6i";
>    };
>  
>    vendorSha256 = "1jqbsda9bch3awdq816w4jybv7wz9mfflmvs5y2wsa2qnhn9nbyp";
>  
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.AppVersion=${version}" ];

Thanks for fixing it. Looks like that upstream is always using [`development`](https://github.com/dundee/gdu/blob/v2.0.0/main.go#L16) and not updating it.
