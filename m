From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unify electrum forks
Date: Mon, 26 Dec 2022 14:51:13 +0000
Message-ID: <207834.rc1057265466@nixpkgs.nixlore.dev>
In-Reply-To: <207834.rc1057257898@nixpkgs.nixlore.dev>
References: <207834@nixpkgs.nixlore.dev> <207834.rc1057257898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207834#discussion_r1057265466
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/grs.nix b/pkgs/applications/misc/electrum/grs.nix
> @@ -63,8 +63,14 @@ python3.pkgs.buildPythonApplication {
> [...]
> +  postPatch = ''
> +    # make compatible with protobuf4 by easing dependencies ...
> +    substituteInPlace ./contrib/requirements/requirements.txt \
> +      --replace "protobuf>=3.12,<4" "protobuf>=3.12"
> +    # ... and regenerating the paymentrequest_pb2.py file
> +    protoc --python_out=. electrum_grs/paymentrequest.proto
> +
> +   substituteInPlace ./electrum_grs/ecc_fast.py \

applied in 7c1eeef919affdd564a01ef0631891d5428eb8f2
