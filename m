From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 06:36:03 +0000
Message-ID: <208537.rc1059711762@nixpkgs.nixlore.dev>
In-Reply-To: <208537.patch.8be7ab60b17f@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.patch.8be7ab60b17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059711762
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix b/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix
> @@ -27,16 +28,22 @@ makeSetupHook {
> [...]
>    ] ++ [
>  
>      # We use the wrapProgram function.
>      makeWrapper
>    ];
> +
> +  # depsTargetTargetPropagated will be buildInputs
> +  # the librsvg above should be removed but kept to not break anything that implicitly depended on its binaries

Maybe move the comment above then. I was quite confused until I noticed it.

Personally, I would just rip the band-aid off. I would not expect this to be very prevalent.
