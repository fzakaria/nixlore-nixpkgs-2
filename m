From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 1.9.1 -> 1.11.0
Date: Tue, 05 Jul 2022 09:23:58 +0000
Message-ID: <178513.rc913582539@nixpkgs.nixlore.dev>
In-Reply-To: <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
References: <178513@nixpkgs.nixlore.dev> <178513.patch.493c076ec610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178513#discussion_r913582539
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/cpptools/default.nix
> @@ -85,27 +67,26 @@ vscode-utils.buildVscodeMarketplaceExtension rec {
> [...]
> +    wrapProgram $out/share/vscode/extensions/ms-vscode.cpptools/debugAdapters/bin/OpenDebugAD7 --prefix PATH : ${lib.makeBinPath [ gdb ]}
> +  '';
> +
> +  meta = with lib; {
> +    license = licenses.unfree;
> +    maintainers = [ maintainers.jraygauthier ];
> +    # A 32 bit linux would also be possible with some effort (specific download of binaries +
> +    # patching of the elf files with 32 bit interpreter).

```suggestion
```
i686 support is not really being worked one. It's totally fine to be x86_64 only and likely i686 would need more work in dependencies.
