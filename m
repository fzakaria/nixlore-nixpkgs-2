From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sat, 11 Dec 2021 19:11:36 +0000
Message-ID: <121583.rc767184608@nixpkgs.nixlore.dev>
In-Reply-To: <121583.rc767063947@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.rc767063947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r767184608
X-GitHub-Login: ShamrockLee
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

> I think it is more of a legal issue and we are only allowed to support adding the extensions to the unmodified vscode to my limited understanding.

That's the original motivation of this PR. (The goal had been to switch to Open VSX until superherontj suggested that it makes more sense to support multiple registries.)

> The question is where you can get a list of extensions

The open-vsx people seems to know the trick, but neither they nor the Microsoft has published any documentation about the technical detail.
