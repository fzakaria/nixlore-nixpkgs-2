From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: add dependencies of ReplayGain plugin
Date: Sat, 21 Oct 2023 07:25:07 +0000
Message-ID: <255222.rc1367683121@nixpkgs.nixlore.dev>
In-Reply-To: <255222.r1691207852@nixpkgs.nixlore.dev>
References: <255222@nixpkgs.nixlore.dev> <255222.r1691207852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255222#discussion_r1367683121
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
> @@ -70,6 +72,9 @@ pythonPackages.buildPythonApplication rec {
>    ''
>    + lib.optionalString (pyqt5.multimediaEnabled) ''
>      makeWrapperArgs+=(--prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "$GST_PLUGIN_SYSTEM_PATH_1_0")
> +  ''
> +  + lib.optionalString enableReplayGain ''
> +    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ rsgain ]})
>    '';

```suggestion
  '' + lib.optionalString enableReplayGain ''
    makeWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ rsgain ]})
  '';
```
