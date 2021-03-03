From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: Add nom-build script
Date: Wed, 03 Mar 2021 13:16:07 +0000
Message-ID: <114903.rc586406985@nixpkgs.nixlore.dev>
In-Reply-To: <114903.patch.65f8db5ff985@nixpkgs.nixlore.dev>
References: <114903@nixpkgs.nixlore.dev> <114903.patch.65f8db5ff985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114903#discussion_r586406985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nix-output-monitor/default.nix b/pkgs/tools/nix/nix-output-monitor/default.nix
> @@ -25,6 +26,13 @@ mkDerivation {
>      ansi-terminal async attoparsec base containers directory HUnit mtl
>      nix-derivation process relude stm text time unix
>    ];
> +  postInstall = ''
> +    cat > $out/bin/nom-build << EOF
> +    #!${runtimeShell}
> +    ${expect}/bin/unbuffer nix-build "\$@" 2>&1 | exec $out/bin/nom

```suggestion
    ${expect}/bin/unbuffer nix-build "\$@" |& exec $out/bin/nom
```
