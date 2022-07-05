From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 1.9.1 -> 1.11.0
Date: Tue, 05 Jul 2022 09:24:06 +0000
Message-ID: <178513.rc913582663@nixpkgs.nixlore.dev>
In-Reply-To: <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
References: <178513@nixpkgs.nixlore.dev> <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178513#discussion_r913582663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/cpptools/default.nix
> @@ -85,27 +67,26 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
> -      # patching of the elf files with 32 bit interpreter).
> -      platforms = [ "x86_64-linux" ];
> -    };
> +  postFixup = lib.optionalString gdbUseFixed ''
> +    wrapProgram $out/share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/OpenDebugAD7 --prefix PATH : ${lib.makeBinPath [ gdb ]}
> +  '';
> +
> +  meta = with lib; {

homepage is missing
