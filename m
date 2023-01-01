From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 06:34:35 +0000
Message-ID: <208537.rc1059711710@nixpkgs.nixlore.dev>
In-Reply-To: <208537.patch.8be7ab60b17f@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.patch.8be7ab60b17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059711710
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -27,16 +28,22 @@ makeSetupHook {
> [...]
>      librsvg
>    ] ++ [
>  
>      # We use the wrapProgram function.
>      makeWrapper
>    ];
> +
> +  # depsTargetTargetPropagated will be buildInputs

Was this meant to be something like

```suggestion
  # depsTargetTargetPropagated will essentially be buildInputs when wrapGAppsHook is placed into nativeBuildInputs
```
