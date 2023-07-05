From: "skyfmmf" <skyfmmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stgit: 1.5 -> 2.3.0
Date: Wed, 05 Jul 2023 22:00:40 +0000
Message-ID: <205220.rc1253697956@nixpkgs.nixlore.dev>
In-Reply-To: <205220.rc1253022347@nixpkgs.nixlore.dev>
References: <205220@nixpkgs.nixlore.dev> <205220.rc1253022347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205220#discussion_r1253697956
X-GitHub-Login: skyfmmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/stgit/default.nix b/pkgs/applications/version-management/stgit/default.nix
> @@ -1,32 +1,48 @@
> [...]
> +  ];
> +  buildInputs = [ curl ];
>  
> -  format = "other";
> +  nativeCheckInputs = [
> +    git perl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.system_cmds darwin.libiconv

I'll fix this with the next release of stgit
