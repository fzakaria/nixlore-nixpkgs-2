From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Sun, 26 Sep 2021 15:55:56 +0000
Message-ID: <139222.rc716224345@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r716224345
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +      done
> +    '' else ''
> +      for executable in $out/lib/${args.pname}/*; do
> +        if [[ -f "$executable" ]] && [[ -x "$executable" ]] && [[ "$executable" != *"dll"* ]]; then
> +          makeWrapper "$executable" "$out/bin/$(basename "$executable")" \
> +            --set DOTNET_ROOT "${dotnet-runtime}" \
> +            --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeDeps}" \
> +            ''${gappsWrapperArgs[@]} \

Quote the array.
```suggestion
            "''${gappsWrapperArgs[@]}" \
```
