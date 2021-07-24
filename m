From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hydrus: Update and improve package
Date: Sat, 24 Jul 2021 15:35:52 +0000
Message-ID: <131298.c886069403@nixpkgs.nixlore.dev>
In-Reply-To: <131298@nixpkgs.nixlore.dev>
References: <131298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131298#issuecomment-886069403
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-rmcgibbo (I know it's a bot)
> Result of `nixpkgs-review pr 131298` at [b80d0a6](https://github.com/NixOS/nixpkgs/commit/b80d0a6b920c5032c8e3f84a39b1d6a95bc26a43) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 3 packages built successfully:
> 1 suggestion:
> 
>     * warning: [duplicate-check-inputs](https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md)
>       Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.
>       Detected duplicates:
>       
>       * python3.9-nose-1.3.7
>       
>       Near pkgs/applications/graphics/hydrus/default.nix:53:3:
>       ```
>          |
>       53 |   checkInputs = with pythonPackages; [  mock httmock nose ];
>          |   ^
>       ```
>       
>       Near pkgs/applications/graphics/hydrus/default.nix:27:3:
>       ```
>          |
>       27 |   propagatedBuildInputs = with pythonPackages; [
>          |   ^
>       ```

removing nose from checkInputs causes the tests to fail
