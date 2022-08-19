From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-town: 7.7.0 -> 7.8.0
Date: Fri, 19 Aug 2022 17:53:00 +0000
Message-ID: <185620.rc950438501@nixpkgs.nixlore.dev>
In-Reply-To: <185620.rc949521638@nixpkgs.nixlore.dev>
References: <185620@nixpkgs.nixlore.dev> <185620.rc949521638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185620#discussion_r950438501
X-GitHub-Login: SuperSandro2000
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

> `go test` runs some `go vet` checks. If you are of the opinion that it would be better to disable them, it can be enforced in `buildGoModule`/`buildGoPackage` with `-vet=off`. I see no point in disabling them for only some individual packages.

Thanks, creating a PR to staging right now to fix similar issues in the future.

#187481
