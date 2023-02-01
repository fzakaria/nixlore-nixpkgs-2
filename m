From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-epub: init at unstable-2022-12-25
Date: Wed, 01 Feb 2023 13:13:45 +0000
Message-ID: <213853.rc1093201351@nixpkgs.nixlore.dev>
In-Reply-To: <213853.rc1092788595@nixpkgs.nixlore.dev>
References: <213853@nixpkgs.nixlore.dev> <213853.rc1092788595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213853#discussion_r1093201351
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/mdbook-epub/default.nix b/pkgs/tools/text/mdbook-epub/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    bzip2
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    CoreServices
> +  ];
> +
> +  passthru = {
> +    tests = {
> +      inherit nix;

mdbook is a dependency of nix, that's why nix is added as a test, which is not applicable to mdbook-epub.

If you follow the linked thread closely you would find that there's currently no direct benefit from removing that darwin inherit. Just keep it as-is is fine (given that it's indeed a dependency of mdbook-epub).
