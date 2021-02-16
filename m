From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Tue, 16 Feb 2021 23:35:33 +0000
Message-ID: <113280.rc577213961@nixpkgs.nixlore.dev>
In-Reply-To: <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.patch.c58e9d3590b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r577213961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/update_exts.sh b/pkgs/misc/vscode-extensions/update_exts.sh
> @@ -0,0 +1,65 @@
> [...]
> +  # Unpack the file we need to stdout then pull out the version
> +  VER=$(jq -r '.version' <(unzip -qc "$EXTTMP/$line.zip" "extension/package.json"))
> +  # Calculate the SHA
> +  SHA=$(nix-hash --flat --base32 --type sha256 "$EXTTMP/$line.zip")
> +
> +  # Clean up.
> +  rm -Rf "$EXTTMP"
> +  # I don't like 'rm -Rf' lurking in my scripts but this seems appropriate.

```suggestion
  rm -rf "$EXTTMP"
```
