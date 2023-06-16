From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stratovirt: init at 2.2.0
Date: Fri, 16 Jun 2023 08:39:08 +0000
Message-ID: <238022.rc1231961414@nixpkgs.nixlore.dev>
In-Reply-To: <238022.patch.f16591bda457@nixpkgs.nixlore.dev>
References: <238022@nixpkgs.nixlore.dev> <238022.patch.f16591bda457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238022#discussion_r1231961414
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/stratovirt/default.nix b/pkgs/applications/virtualization/stratovirt/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pkg-config
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  buildInputs = [
> +    pixman
> +    libcap_ng
> +    cyrus_sasl.dev

Why grab specific outputs like this?  It's a bit unusual, and makes it harder to rearrange outputs of those packages in future.
