From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [WIP] vscode-extensions: support multiple extension registries
Date: Sat, 11 Dec 2021 18:39:40 +0000
Message-ID: <121583.rc767181900@nixpkgs.nixlore.dev>
In-Reply-To: <121583.rc767063947@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev> <121583.rc767063947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583#discussion_r767181900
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

What a bad news.

Now the revelant APIs for the VSCode Marketplace are only `serviceUrl` and `itemUrl`~, whics are also what the VSCode-like editors use query the extensions~.

I haven't found any publicly available documentation about the query, but Open VSX has already implemented [a server-side relay]{https://github.com/eclipse/openvsx/wiki/Using-Open-VSX-in-VS-Code). Maybe they have already figured out the trick.

We may still have to manually/semi-automatically maintain the extension list until someone finds a way to use the `serviceUrl`.
