From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add flutter support to nixpkgs
Date: Sun, 05 Dec 2021 04:41:39 +0000
Message-ID: <147107.rc762509701@nixpkgs.nixlore.dev>
In-Reply-To: <147107.patch.fd41185d862e@nixpkgs.nixlore.dev>
References: <147107@nixpkgs.nixlore.dev> <147107.patch.fd41185d862e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147107#discussion_r762509701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
> @@ -0,0 +1,272 @@
> [...]
> +    # flutter dev tools
> +    cmake
> +    ninja
> +    pkg-config
> +    wrapGAppsHook
> +    # flutter likes dynamic linking
> +    autoPatchelfHook
> +  ] ++ (lib.optionals (args ? nativeBuildInputs) args.nativeBuildInputs);

```suggestion
  ] ++ lib.optionals (args ? nativeBuildInputs) args.nativeBuildInputs;
```
