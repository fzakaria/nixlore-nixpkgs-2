From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update mongodb to 4.4/5.0
Date: Tue, 21 Sep 2021 04:22:41 +0000
Message-ID: <137939.rc712684365@nixpkgs.nixlore.dev>
In-Reply-To: <137939.rc712001658@nixpkgs.nixlore.dev>
References: <137939@nixpkgs.nixlore.dev> <137939.rc712001658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137939#discussion_r712684365
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
> @@ -1,27 +1,50 @@
> [...]
> +, openssl
> +, libpcap
> +, python3
> +, curl
> +, Security
> +, CoreFoundation
> +, cctools
> +, lzma ? null

Not quite. The lzma/xz dependency is only needed starting in MongoDB 4.4. on x86_64-linux. For earlier versions it is not required thus the option. Is there a more elegant way to do this?
