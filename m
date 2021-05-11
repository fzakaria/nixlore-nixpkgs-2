From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Tue, 11 May 2021 08:59:51 +0000
Message-ID: <118232.rc629983260@nixpkgs.nixlore.dev>
In-Reply-To: <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.patch.b642ac7b707f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r629983260
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +  # Map the list of extensions to an attrset based on the pname as key, which is more human readable than the UUID
> +  # We also take care of conflict renaming in here
> +  mapReadableNames = extensions: lib.trivial.pipe extensions [
> +    # Filter out all extensions that map to null
> +    (lib.filter (extension:
> +      !(
> +        (builtins.hasAttr extension.extensionUuid extensionRenames)
> +        && (isNull (builtins.getAttr extension.extensionUuid extensionRenames))

`isNull` is deprecated: https://nixos.org/manual/nix/stable/#builtin-isNull
