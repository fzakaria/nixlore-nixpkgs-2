From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles: return autoupdater
Date: Sat, 16 Jul 2022 23:29:08 +0000
Message-ID: <169493.rc922748992@nixpkgs.nixlore.dev>
In-Reply-To: <169493.rc922518279@nixpkgs.nixlore.dev>
References: <169493@nixpkgs.nixlore.dev> <169493.rc922518279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169493#discussion_r922748992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -95,6 +95,11 @@ python3Packages.buildPythonApplication rec {
>      makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
>    '';
>  
> +  passthru.updateScript = gitUpdater {
> +    inherit pname version;
> +    url = "https://github.com/bottlesdevs/Bottles.git";

It is used in the unstable updater, so that needs to work https://github.com/NixOS/nixpkgs/blob/dc7513c64078aaeef5842ce74585dc9d7bc08b4d/pkgs/common-updater/unstable-updater.nix#L52


```ShellSession
nix-repl> bottles.src.gitRepoUrl
"https://github.com/bottlesdevs/bottles.git"
```
