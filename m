From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensor: fix tests, this time in a longterm way
Date: Fri, 20 Jan 2023 06:28:00 +0000
Message-ID: <211625.rc1082148065@nixpkgs.nixlore.dev>
In-Reply-To: <211625.patch.5054a3063230@nixpkgs.nixlore.dev>
References: <211625@nixpkgs.nixlore.dev> <211625.patch.5054a3063230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211625#discussion_r1082148065
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/licensor/default.nix b/pkgs/tools/misc/licensor/default.nix
> @@ -17,14 +17,10 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      name = "support-for-2022.patch";
> -      url = "https://github.com/raftario/licensor/commit/6b2f248e5ad9e454fe30d71397691e47ac69b19e.patch";
> -      sha256 = "sha256-kXiY5s2kuU+ibV3RpBoy7y3cmJU+gECBTsmRXWBOTP8=";
> -    })
> -  ];
> +  # https://github.com/raftario/licensor/issues/67
> +  postPatch = ''
> +    sed "/Copyright (c) 2021/s/2021/$(date +%Y)/" -i tests/integration.rs

No. This is not deterministic. Maybe we should just skip that flaky test instead.

```
  checkFlags = ["--skip=license_and_name"];
```

EDIT: Okay it only affects the test, so it should be okay. But IMO it's still better to just skip it.
