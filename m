From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] applications/development: /s/name/pname&version/
Date: Wed, 16 Jun 2021 01:13:33 +0000
Message-ID: <126894.rc652275735@nixpkgs.nixlore.dev>
In-Reply-To: <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
References: <126894@nixpkgs.nixlore.dev> <126894.patch.6f04cd0e6967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126894#discussion_r652275735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/neoload/default.nix b/pkgs/development/tools/neoload/default.nix
> @@ -30,15 +30,16 @@ let dotInstall4j = path: writeTextFile { name = "dot-install4j"; text = ''
> [...]
>    src = fetchurl (
>      if stdenv.hostPlatform.system == "x86_64-linux" then
> -      { url = "http://neoload.installers.neotys.com/documents/download/neoload/v4.1/neoload_4_1_4_linux_x64.sh";
> +      { url = "http://neoload.installers.neotys.com/documents/download/${pname}/v${lib.versions.majorMinor version}/${pname}_4_1_4_linux_x64.sh";
>          sha256 = "199jcf5a0nwfm8wfld2rcjgq64g91vvz2bkmki8dxfzf1yasifcd"; }
>      else
> -      { url = "http://neoload.installers.neotys.com/documents/download/neoload/v4.1/neoload_4_1_4_linux_x86.sh";
> +      { url = "http://neoload.installers.neotys.com/documents/download/${pname}/v${lib.versions.majorMinor version}/${pname}_4_1_4_linux_x86.sh";

```suggestion
      { url = "http://neoload.installers.neotys.com/documents/download/${pname}/v${lib.versions.majorMinor version}/${pname}_${replaceStrings [ "." ] [ "_" ] version}_linux_x86.sh";
```
