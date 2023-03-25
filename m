From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_vscode-extensions.contextmapper.context-mapper-?= =?utf-8?q?vscode-extension:_init=E2=80=A6?=
Date: Sat, 25 Mar 2023 12:25:31 +0000
Message-ID: <200386.rc1148361097@nixpkgs.nixlore.dev>
In-Reply-To: <200386.patch.ec50349c2b1c@nixpkgs.nixlore.dev>
References: <200386@nixpkgs.nixlore.dev> <200386.patch.ec50349c2b1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200386#discussion_r1148361097
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/contextmapper.context-mapper-vscode-extension/default.nix b/pkgs/applications/editors/vscode/extensions/contextmapper.context-mapper-vscode-extension/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    wrapProgram $out/share/vscode/extensions/contextmapper.context-mapper-vscode-extension/lsp/bin/context-mapper-lsp \
> +      --prefix JAVA_HOME : ${jdk11}
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
Reasoning:
* https://github.com/atorres1985-contrib/nixpkgs/commit/451dfa6d84586b5cb83e6a7254689dff66b4523a
