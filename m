From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: allow lldb to be used as vscode extension again
Date: Mon, 17 Apr 2023 09:55:55 +0000
Message-ID: <218709.rc1168453442@nixpkgs.nixlore.dev>
In-Reply-To: <218709.rc1167894668@nixpkgs.nixlore.dev>
References: <218709@nixpkgs.nixlore.dev> <218709.rc1167894668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218709#discussion_r1168453442
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -103,23 +103,23 @@ let
>  
>    toExtensionJsonEntry = ext: rec {
>      identifier = {
> -      id = ext.vscodeExtUniqueId;
> +      id = ext.vscodeExtUniqueId or (lib.head (lib.attrNames (builtins.readDir "${ext}/share/vscode/extensions")));

Only if `vscodeExtUniqueId` is missing, which right now throws an error.

Otherwise the behavoir is not changed.
