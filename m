From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: added patch to support master_preferences
Date: Sun, 21 Aug 2022 01:45:49 +0000
Message-ID: <187300.rc950773095@nixpkgs.nixlore.dev>
In-Reply-To: <187300.patch.6f1aa9b04fba@nixpkgs.nixlore.dev>
References: <187300@nixpkgs.nixlore.dev> <187300.patch.6f1aa9b04fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187300#discussion_r950773095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
> @@ -96,20 +115,61 @@ in
> [...]
> +
> +      # Build full file list
> +      allFiles = let
> +        fullListFiles = map (
> +          folder:
> +            lib.mapAttrsToList (name: value: { name = "${folder}/${name}"; inherit value; }) commonStructure
> +        ) baseFolders;
> +      in builtins.listToAttrs (lib.flatten fullListFiles);

```suggestion
      in listToAttrs (lib.flatten fullListFiles);
```
