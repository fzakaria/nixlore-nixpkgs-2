From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: fix symlink to executable
Date: Thu, 20 May 2021 16:57:24 +0000
Message-ID: <123811.rc636285926@nixpkgs.nixlore.dev>
In-Reply-To: <123811.patch.9d51dd826c36@nixpkgs.nixlore.dev>
References: <123811@nixpkgs.nixlore.dev> <123811.patch.9d51dd826c36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123811#discussion_r636285926
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -77,7 +77,7 @@ let
>      '' + (if system == "x86_64-darwin" then ''
>        mkdir -p "$out/Applications/${longName}.app" $out/bin
>        cp -r ./* "$out/Applications/${longName}.app"
> -      ln -s "$out/Applications/${longName}.app/Contents/Resources/app/bin/code" $out/bin/${executableName}
> +      ln -s "$out/Applications/${longName}.app/Contents/Resources/app/bin/codium" $out/bin/${executableName}

This would break "regular" vscode, but I think this should work:

```suggestion
      ln -s "$out/Applications/${longName}.app/Contents/Resources/app/bin/${executableName}" $out/bin/${executableName}
```
