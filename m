From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Sun, 26 Sep 2021 15:55:04 +0000
Message-ID: <139222.rc716224241@nixpkgs.nixlore.dev>
In-Reply-To: <139222.rc715115080@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.rc715115080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r716224241
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +      for executable in ''${executables}; do
> +        execPath="$out/lib/${args.pname}/$executable"
> +
> +        if [[ -f "$execPath" ]] && [[ -x "$execPath" ]]; then
> +          makeWrapper "$execPath" "$out/bin/$(basename "$executable")" \
> +            --set DOTNET_ROOT "${dotnet-runtime}" \
> +            --suffix LD_LIBRARY_PATH : "${lib.makeLibraryPath buildInputs}" \
> +            ''${gappsWrapperArgs[@]} \

Quote the array.
```suggestion
            "''${gappsWrapperArgs[@]}" \
```
