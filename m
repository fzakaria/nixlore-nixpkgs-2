From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.clion: add patchelf invocations for new binaries
Date: Tue, 20 Apr 2021 16:48:05 +0000
Message-ID: <119905.rc616866693@nixpkgs.nixlore.dev>
In-Reply-To: <119905.patch.d94d7c771472@nixpkgs.nixlore.dev>
References: <119905@nixpkgs.nixlore.dev> <119905.patch.d94d7c771472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119905#discussion_r616866693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
> @@ -25,52 +28,23 @@ let
>          platforms = platforms.linux;
>        };
>      }).overrideAttrs (attrs: {
> +      nativeBuildInputs = (attrs.nativeBuildInputs or []) ++ optional (stdenv.isLinux) [
> +        autoPatchelfHook
> +      ];
> +      buildInputs = (attrs.buildInputs or []) ++ optional (stdenv.isLinux) [

```suggestion
      buildInputs = (attrs.buildInputs or []) ++ optionals (stdenv.isLinux) [
```
