From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 20:04:25 +0000
Message-ID: <124866.rc641979046@nixpkgs.nixlore.dev>
In-Reply-To: <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.patch.6d6bc9f70b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641979046
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,66 @@
> [...]
> +     Usage in a nix flake:
> +       {
> +         description = "Flake demo";
> +
> +         inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
> +
> +         outputs = { self, nixpkgs }:
> +           nixpkgs.lib.mapDefaultSystems self.inputs (inputs:

Maybe this variant would be interesting too?

```suggestion
         outputs = nixpkgs.lib.mapDefaultSystems (inputs:
```
