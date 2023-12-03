From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] famistudio: init source-built version
Date: Sun, 03 Dec 2023 20:37:22 +0000
Message-ID: <243238.rc1413203292@nixpkgs.nixlore.dev>
In-Reply-To: <243238.rc1413184329@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev> <243238.rc1413184329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238#discussion_r1413203292
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/famistudio/default.nix b/pkgs/applications/audio/famistudio/default.nix
> @@ -1,59 +1,111 @@
> [...]
> -  src = fetchzip {
> -    url = "https://github.com/BleuBleu/FamiStudio/releases/download/${version}/FamiStudio${lib.strings.concatStrings (lib.splitVersion version)}-LinuxAMD64.zip";
> -    stripRoot = false;
> -    hash = "sha256-eAdv0oObczbs8QLGYbxCrdFk/gN5DOCJ1dp/tg8JWIc=";
> +  src = fetchFromGitHub {
> +    owner = "BleuBleu";
> +    repo = "FamiStudio";
> +    # has tags and branches with the same name

If you think it's preferred and not worth to comment on, then please make sure that this preference is expressed in some documentation so it's not just a "you gotta know" kinda preference.

https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub currently just says

> `rev` corresponds to the Git commit hash or tag (e.g `v1.0`) that will be downloaded from Git.

so it wouldn't be obvious to me. :confused:
