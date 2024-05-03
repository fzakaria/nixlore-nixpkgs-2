From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gurk: init at 0.2.3
Date: Fri, 03 May 2024 07:36:01 +0000
Message-ID: <157054.rc1588842846@nixpkgs.nixlore.dev>
In-Reply-To: <157054.patch.c58c140144ef@nixpkgs.nixlore.dev>
References: <157054@nixpkgs.nixlore.dev> <157054.patch.c58c140144ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157054#discussion_r1588842846
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gurk/default.nix b/pkgs/applications/networking/instant-messengers/gurk/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  cargoSha256 = "07ccd61crx2fnh4bh78z6cqmsh2hbgz36scyhwipz7hg2aqbis8b";
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  preBuild = ''
> +  export PROTOC=${protobuf}/bin/protoc
> +  export PROTOC_INCLUDE="${protobuf}/include";
> +  '';

```suggestion
  nativeBuildInputs = [ pkg-config ];

  buildInputs = [ protobuf ];
```
shouldn't cargo be able to find this with pkg-config?
