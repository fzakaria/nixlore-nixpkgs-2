From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obsidian: add uri scheme support to obsidian.desktop file
Date: Tue, 01 Feb 2022 18:58:35 +0000
Message-ID: <157333.rc796905061@nixpkgs.nixlore.dev>
In-Reply-To: <157333.patch.a1a778f3d891@nixpkgs.nixlore.dev>
References: <157333@nixpkgs.nixlore.dev> <157333.patch.a1a778f3d891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157333#discussion_r796905061
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/obsidian/default.nix b/pkgs/applications/misc/obsidian/default.nix
> @@ -14,8 +14,9 @@ let
>      desktopName = "Obsidian";
>      comment = "Knowledge base";
>      icon = "obsidian";
> -    exec = "obsidian";
> +    exec = "obsidian %u";
>      categories = "Office";
> +    mimeType = "text/html;x-scheme-handler/obsidian;";

I believe you only need the `x-scheme-handler/obsidian;` part to handle `obsidian://` scheme.
But not the `text/html;` part.
