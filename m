From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wuzz: unbreak
Date: Sat, 15 Jul 2023 08:13:43 +0000
Message-ID: <243592.rc1264358075@nixpkgs.nixlore.dev>
In-Reply-To: <243592.patch.7d80417710a9@nixpkgs.nixlore.dev>
References: <243592@nixpkgs.nixlore.dev> <243592.patch.7d80417710a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243592#discussion_r1264358075
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wuzz/default.nix b/pkgs/tools/networking/wuzz/default.nix
> @@ -11,13 +11,21 @@ buildGoModule rec {
> [...]
> +    # https://github.com/asciimoo/wuzz/pull/146
> +    (fetchpatch {
> +      url = "https://github.com/asciimoo/wuzz/commit/bb4c4fff794f160920df1d3b87541b28f071862c.patch";
> +      hash = "sha256-nbgwmST36nB5ia3mgZvkwAVqJfznvFnNyzdoyo51kLg=";
> +    })
> +  ];
> +
> +  vendorSha256 = "sha256-oIm6DWSs6ZDKi6joxydguSXxqtGyKP21cmWtz8MkeIQ=";

```suggestion
  vendorHash = "sha256-oIm6DWSs6ZDKi6joxydguSXxqtGyKP21cmWtz8MkeIQ=";
```
