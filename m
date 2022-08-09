From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: fix build on darwin
Date: Tue, 09 Aug 2022 11:36:45 +0000
Message-ID: <185714.rc941231163@nixpkgs.nixlore.dev>
In-Reply-To: <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
References: <185714@nixpkgs.nixlore.dev> <185714.patch.6c181fcbd07f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185714#discussion_r941231163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -78,6 +83,16 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-1VMvqITJQ9xI8ZEUc91mOrpAejs1yqewS6wUGbQeWQg=";
>    };
>  
> +  # Cocoa headers are not packaged in the tarball

Could you open a bug upstream so that they are added? Having to update multiple hashes when updating is quite annoying since we can no longer simply use `update-source-version`. Alternatively, you could add an update script ([example](https://github.com/NixOS/nixpkgs/blob/2839e5c7fad06c731008884cac9325f596363432/pkgs/tools/graphics/gmic/default.nix#L80-L99)).
