From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sun, 30 May 2021 00:24:16 +0000
Message-ID: <124866.rc641999241@nixpkgs.nixlore.dev>
In-Reply-To: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641999241
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,66 @@
> [...]
> +       => { hello = { x86_64-linux = 42; }; }
> +  */
> +  mapSystems = systems: inputs: f:
> +    let
> +      op = attrs: system:
> +        let
> +          inputs' = builtins.mapAttrs (_: input: builtins.mapAttrs (_: attrs:
> +            attrs.${system}) input) inputs;

Maybe something like

```suggestion
            attrs.${system} or attrs) input) inputs;
```

to make platform-independent attributes available.
