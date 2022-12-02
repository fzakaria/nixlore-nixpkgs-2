From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages."@azure/static-web-apps-cli": init at 1.0.3
Date: Fri, 02 Dec 2022 10:52:55 +0000
Message-ID: <204074.rc1038022899@nixpkgs.nixlore.dev>
In-Reply-To: <204074.patch.65fbe4aab52a@nixpkgs.nixlore.dev>
References: <204074@nixpkgs.nixlore.dev> <204074.patch.65fbe4aab52a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204074#discussion_r1038022899
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
> @@ -81,6 +81,22 @@ final: prev: {
> [...]
> +      final.node-gyp-build
> +    ];
> +    postFixup = ''
> +      wrapProgram "$out/bin/swa" \
> +        --prefix PATH : ${lib.makeBinPath [ nodejs ]} \
> +        --prefix PATH : "$out/bin"
> +      substituteInPlace $out/lib/node_modules/@azure/static-web-apps-cli/node_modules/spawn-command/lib/spawn-command.js \
> +        --replace "/bin/sh" "${pkgs.bash}/bin/bash"

```suggestion
        --replace "/bin/sh" "${pkgs.runtimeShell}"
```
