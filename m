From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Mon, 26 Apr 2021 10:37:27 +0000
Message-ID: <99968.rc620175911@nixpkgs.nixlore.dev>
In-Reply-To: <99968.rc619840419@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev> <99968.rc619840419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#discussion_r620175911
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -97,4 +99,64 @@ in
> [...]
> +
> +    passthru = {
> +      inherit executableName;
> +      inherit (unwrapped) pname version; # for home-manager module
> +    };
> +
> +    meta = meta // {
> +      description = ''

> I think this is mostly subjective. If someone was searching using https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&query=vscode , then they would find both results. 

True, and this is also the use case for which I care. I'm imagining people clicking on `vscode`, reading the description, installing it, encountering bugs and not knowing that they should have looked at `vscode.fhs`.
