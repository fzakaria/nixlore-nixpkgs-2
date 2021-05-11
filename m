From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 11 May 2021 09:02:09 +0000
Message-ID: <118232.rc629985016@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r629985016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    lib.trivial.pipe extensions [
> +      (map (extension: lib.nameValuePair extension.extensionUuid extension))
> +      builtins.listToAttrs
> +    ];
> +
> +  # Map the list of extensions to an attrset based on the pname as key, which is more human readable than the UUID
> +  # We also take care of conflict renaming in here
> +  mapReadableNames = extensions: lib.trivial.pipe extensions [

The argument could be called `extensionList` as well to distinguish it from the attribute set.
