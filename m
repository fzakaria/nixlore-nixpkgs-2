From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 7.7.0 -> 7.8.0
Date: Thu, 18 Aug 2022 20:30:33 +0000
Message-ID: <185620.rc949570966@nixpkgs.nixlore.dev>
In-Reply-To: <185620.rc949521638@nixpkgs.nixlore.dev>
References: <185620@nixpkgs.nixlore.dev> <185620.rc949521638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185620#discussion_r949570966
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/git-town/default.nix b/pkgs/tools/misc/git-town/default.nix
> @@ -1,16 +1,25 @@
> [...]
> +  patches = [
> +    # Fix "go vet" when building using Go 1.18.
> +    (fetchpatch {
> +      name = "fix-go-vet-in-go-1.18.patch";
> +      url = "https://github.com/git-town/git-town/commit/23eb0aca7b28c6a0afc21db553aa0e35d35891aa.patch";
> +      sha256 = "sha256-EyfhKVrQxRJNrYqaZI04dJogaXs1J+bbOIu7p8g2Clc=";
> +    })
> +  ];

I personally don't agree, unless the linter in question is purely focused on style enforcement. Even then, I would only diverge from upstream and disable it if it is causing other problems.

If this is a policy within `nixpkgs`, I don't mind following it, however.
