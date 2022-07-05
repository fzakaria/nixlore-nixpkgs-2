From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 1.9.1 -> 1.11.0
Date: Tue, 05 Jul 2022 11:55:01 +0000
Message-ID: <178513.rc913710716@nixpkgs.nixlore.dev>
In-Reply-To: <178513.rc913583058@nixpkgs.nixlore.dev>
References: <178513@nixpkgs.nixlore.dev> <178513.rc913583058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178513#discussion_r913710716
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix b/pkgs/applications/editors/vscode/extensions/mktplcExtRefToFetchArgs.nix
> @@ -1,6 +1,9 @@
> -{ publisher, name, version, sha256 ? "" }:
> +{ publisher, name, version, sha256 ? "", arch ? "" }:
> +let
> +  archurl = (if arch == "" then "" else "?targetPlatform=${arch}");

This would require a dependency on `lib`, which in turn would require changes to the rest of the vscode extension build system. Is that worth it?
