From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 1.8.9 -> 1.8.11
Date: Fri, 30 Jul 2021 18:36:29 +0000
Message-ID: <131857.rc680147476@nixpkgs.nixlore.dev>
In-Reply-To: <131857.rc679065567@nixpkgs.nixlore.dev>
References: <131857@nixpkgs.nixlore.dev> <131857.rc679065567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131857#discussion_r680147476
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fluent-bit/default.nix b/pkgs/tools/misc/fluent-bit/default.nix
> @@ -1,26 +1,33 @@
> [...]
> +    sha256 = "1hayis4rncfs7jh5qz7q92kcivfvqsp3i98529i1vmc8yxv694r0";
>    };
>  
> -  nativeBuildInputs = [ cmake flex bison ];
> +  nativeBuildInputs = [ cmake flex bison pkgconfig ];
>  
> -  buildInputs = lib.optionals stdenv.isLinux [ systemd ];
> +  buildInputs = [ openssl ] ++ lib.optionals stdenv.isLinux [ systemd ];

I don't have access to a darwin machine to test. It should at least build. I don't see code for Apple's Secure Transport: https://github.com/fluent/fluent-bit/tree/master/src/tls

We could restrict it to Linux since nobody is probably using this on Darwin anyway. :smiley:
