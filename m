From: "dyaso" <dyaso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Sat, 25 Jun 2022 14:42:57 +0000
Message-ID: <124963.c1166302627@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-1166302627
X-GitHub-Login: dyaso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Managed to get it creating a C++ project without errors: I used this script
```sh
#!/bin/sh

replace_with_store_copy () {
	config_copy="$HOME/.config/unreal-engine-nix-workdir/$1"

	if [[ -L $config_copy ]]; then
		store_copy=$(readlink $config_copy)
		unlink $config_copy
		cp $store_copy $config_copy
		chmod +w $config_copy
	fi
}

while IFS= read -r line; do
    replace_with_store_copy $line
done < "$1"
```
to replace these files with the store copies
```
Engine/Intermediate/Build/XmlConfigCache.bin
Engine/Binaries/DotNET/UnrealBuildTool/UnrealBuildTool.dll
Engine/Intermediate/Build/BuildRules/UE5Rules.dll
Engine/Intermediate/Build/BuildRules/UE5RulesManifest.json
Engine/Intermediate/Build/BuildRules/UE5ProgramRules.dll
Engine/Intermediate/Build/BuildRules/UE5ProgramRulesManifest.json
```
Unfortunately the IDE (vscode) that then opens says "Make not found.", and trying to compile the project from within the editor produces

`ERROR: Unhandled exception: System.UnauthorizedAccessException: Access to the path '/home/user/.config/unreal-engine-nix-workdir/Engine/Intermediate/Build/SourceFileCache.bin' is denied.`

Before i try replacing a bunch more things: is this similar to the "tweaks" you did, or am i going down the wrong path?
