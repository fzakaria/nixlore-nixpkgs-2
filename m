From: "HaxSam" <HaxSam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] ani-cli: cleanup package
Date: Sat, 06 May 2023 10:39:18 +0000
Message-ID: <230301.rc1186678342@nixpkgs.nixlore.dev>
In-Reply-To: <230301.rc1186676565@nixpkgs.nixlore.dev>
References: <230301@nixpkgs.nixlore.dev> <230301.rc1186676565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230301#discussion_r1186678342
X-GitHub-Login: HaxSam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ani-cli/default.nix b/pkgs/applications/video/ani-cli/default.nix
> @@ -22,16 +30,17 @@ stdenvNoCC.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ gnugrep gnused curl fzf ffmpeg aria2 ]

Is there a way to get the runtime dependencies when I create a shell for this package for example
```nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  inputsFrom = [ pkgs.ani-cli ];
}
```
that's the reason why I wanted to put them into the build inputs
