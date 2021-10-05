From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Tue, 05 Oct 2021 21:22:50 +0000
Message-ID: <139222.rc722717275@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r722717275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +        --no-self-contained \
> +        "''${dotnetInstallFlags[@]}"  \
> +        "''${dotnetFlags[@]}"
> +    '' + (if executables != null then ''
> +      for executable in ''${executables}; do
> +        execPath="$out/lib/${args.pname}/$executable"
> +
> +        if [[ -f "$execPath" ]] && [[ -x "$execPath" ]]; then

```suggestion
        if [[ -f "$execPath" && -x "$execPath" ]]; then
```
