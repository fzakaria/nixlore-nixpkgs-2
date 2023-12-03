From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] famistudio: init source-built version
Date: Sun, 03 Dec 2023 19:03:16 +0000
Message-ID: <243238.rc1413183923@nixpkgs.nixlore.dev>
In-Reply-To: <243238.patch.ee6c911964c6@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev> <243238.patch.ee6c911964c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238#discussion_r1413183923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/famistudio-bin/package.nix b/pkgs/by-name/fa/famistudio-bin/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "famistudio-bin";
> +  version = "4.1.3";
> +
> +  src = fetchzip {
> +    url = "https://github.com/BleuBleu/FamiStudio/releases/download/${finalAttrs.version}/FamiStudio${lib.strings.concatStrings (lib.splitVersion finalAttrs.version)}-LinuxAMD64.zip";

```suggestion
    url = "https://github.com/BleuBleu/FamiStudio/releases/download/${finalAttrs.version}/FamiStudio${lib.replaceStrings ["."] [""] finalAttrs.version}-LinuxAMD64.zip";
```
Using replaceStrings is simpler and the internal placings does not matter for outside uses, please don't use them.
