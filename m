From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: allow lldb to be used as vscode extension again
Date: Wed, 19 Apr 2023 06:11:52 +0000
Message-ID: <218709.rc1170849972@nixpkgs.nixlore.dev>
In-Reply-To: <218709.patch.f76570ffb263@nixpkgs.nixlore.dev>
References: <218709@nixpkgs.nixlore.dev> <218709.patch.f76570ffb263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218709#discussion_r1170849972
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -103,23 +103,23 @@ let
> [...]
>      identifier = {
> -      id = ext.vscodeExtUniqueId;
> +      id = ext.vscodeExtUniqueId or (lib.head (lib.attrNames (builtins.readDir "${ext}/share/vscode/extensions")));
>        uuid = "";
>      };
>  
> -    version = ext.version;
> +    version = ext.version or (lib.getversion ext.name);

Is `lib.getversion` a thing? I think you meant `lib.getVersion`
