From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: install SVG icon
Date: Sun, 07 Aug 2022 17:36:43 +0000
Message-ID: <185572.rc939699857@nixpkgs.nixlore.dev>
In-Reply-To: <185572.patch.b5da87b45542@nixpkgs.nixlore.dev>
References: <185572@nixpkgs.nixlore.dev> <185572.patch.b5da87b45542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185572#discussion_r939699857
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -21,6 +21,11 @@ let
>      aarch64-darwin = "1zhvbn6kmp99a5p0299256fm08y67rfzz03zygif7y20zrmr27ka";
>      armv7l-linux = "0jn2li0j1cmk5m61ha6m4lskc80q1j7mfmgidc3x9x9yiv6yacr7";
>    }.${system} or throwSystem;
> +
> +  icons = if stdenv.isDarwin || isInsiders then "" else fetchzip {

Since this variable is only lazy evaluated, no conditions are needed here.
```suggestion
  icons = fetchzip {
```
