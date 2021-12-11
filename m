From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sat, 11 Dec 2021 18:46:31 +0000
Message-ID: <121583.rc767182500@nixpkgs.nixlore.dev>
In-Reply-To: <121583.rc767063947@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.rc767063947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r767182500
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-registries/vscode-marketplace/default.nix b/pkgs/misc/vscode-registries/vscode-marketplace/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +let
> +
> +  registry-reference-list-fetched = lib.importJSON ./registry-reference-list.json;
> +
> +  base = final:
> +    {
> +      cacheUrl = "https://vscode.blob.core.windows.net/gallery/index";

I think it is more of a legal issue and we are only allowed to support adding the extensions to the unmodified vscode to my limited understanding. The website https://marketplace.visualstudio.com/vscode contains "Download extension" links that at least show the link for individual extensions. The question is where you can get a list of extensions
