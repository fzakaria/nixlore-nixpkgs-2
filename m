From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitizen: add shell completions
Date: Mon, 04 Sep 2023 01:44:13 +0000
Message-ID: <253148.rc1314365340@nixpkgs.nixlore.dev>
In-Reply-To: <253148.patch.2a780f557239@nixpkgs.nixlore.dev>
References: <253148@nixpkgs.nixlore.dev> <253148.patch.2a780f557239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253148#discussion_r1314365340
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/commitizen/default.nix b/pkgs/applications/version-management/commitizen/default.nix
> @@ -77,6 +79,17 @@ python3.pkgs.buildPythonApplication rec {
>      "test_commitizen_debug_excepthook"
>    ];
>  
> +  postInstall =

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)
```
