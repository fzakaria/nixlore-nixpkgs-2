From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_5: init at 5.0.0
Date: Tue, 25 Jan 2022 03:36:49 +0000
Message-ID: <156110.rc791331003@nixpkgs.nixlore.dev>
In-Reply-To: <156110.patch.ed55d1f607dd@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev> <156110.patch.ed55d1f607dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110#discussion_r791331003
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_5/default.nix
> @@ -0,0 +1,665 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  # Save paths to hardcoded dependencies so Nix can detect them.
> +  # This is needed because the templates get tar’d up into a .jar.
> +  postFixup = ''
> +    mkdir -p $out/nix-support
> +    echo "${defaultShellPath}" >> $out/nix-support/depends

There's an additional dependency required here, see https://github.com/NixOS/nixpkgs/pull/155949:
```suggestion
    echo "${defaultShellPath}" >> $out/nix-support/depends
    # The string literal specifying the path to the bazel-rc file is sometimes
    # stored non-contiguously in the binary due to gcc optimisations, which leads
    # Nix to miss the hash when scanning for dependencies
    echo "${bazelRC}" >> $out/nix-support/depends
```
