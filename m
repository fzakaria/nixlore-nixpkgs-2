From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Tue, 05 Oct 2021 21:22:39 +0000
Message-ID: <139222.rc722717164@nixpkgs.nixlore.dev>
In-Reply-To: <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev> <139222.patch.b41e7b572ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#discussion_r722717164
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +        else
> +          echo "Specified binary \"$executable\" is either not an executable, or does not exist!"
> +          exit 1
> +        fi
> +      done
> +    '' else ''
> +      for executable in $out/lib/${args.pname}/*; do
> +        if [[ -f "$executable" ]] && [[ -x "$executable" ]] && [[ "$executable" != *"dll"* ]]; then

```suggestion
        if [[ -f "$executable" && -x "$executable" && "$executable" != *"dll"* ]]; then
```
