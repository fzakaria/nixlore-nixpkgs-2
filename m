From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: add vscode-with-extensions compatibility
Date: Sat, 17 Jun 2023 14:15:29 +0000
Message-ID: <192889.rc1233069057@nixpkgs.nixlore.dev>
In-Reply-To: <192889.rc1233063745@nixpkgs.nixlore.dev>
References: <192889@nixpkgs.nixlore.dev> <192889.rc1233063745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192889#discussion_r1233069057
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -241,6 +241,9 @@ in stdenv.mkDerivation rec {
>      prefetchYarnCache = lib.overrideDerivation yarnCache (d: {
>        outputHash = lib.fakeSha256;
>      });
> +    # vscode-with-extensions compatibility
> +    executableName = "code-server";
> +    longName = "Visual Studio Code Server";

vscode-with-extensions needs those to evaluate

https://github.com/NixOS/nixpkgs/blob/7a7242db844fdb9e64ee2d7cf345febaebb07b24/pkgs/applications/editors/vscode/with-extensions.nix#L45
