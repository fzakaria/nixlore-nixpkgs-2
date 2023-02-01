From: "yuuyins" <yuuyins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook-epub: init at unstable-2022-12-25
Date: Wed, 01 Feb 2023 12:57:09 +0000
Message-ID: <213853.rc1093183459@nixpkgs.nixlore.dev>
In-Reply-To: <213853.rc1092788595@nixpkgs.nixlore.dev>
References: <213853@nixpkgs.nixlore.dev> <213853.rc1092788595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213853#discussion_r1093183459
X-GitHub-Login: yuuyins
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

also according to https://github.com/NixOS/nixpkgs/issues/204303

do you know if i should remove the darwin specific inherits, build inputs?
