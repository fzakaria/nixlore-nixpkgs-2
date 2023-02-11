From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subtitleedit: init at 3.6.11
Date: Sat, 11 Feb 2023 21:21:38 +0000
Message-ID: <215877.rc1103698826@nixpkgs.nixlore.dev>
In-Reply-To: <215877.patch.6c07e1b78c5a@nixpkgs.nixlore.dev>
References: <215877@nixpkgs.nixlore.dev> <215877.patch.6c07e1b78c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215877#discussion_r1103698826
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subtitleedit/default.nix b/pkgs/applications/video/subtitleedit/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  replaceStrings = lib.replaceStrings;
> +in
> +stdenv.mkDerivation rec {
> +  pname = "subtitleedit";
> +  version = "3.6.11";
> +
> +  src = fetchzip {
> +    url = "https://github.com/SubtitleEdit/subtitleedit/releases/download/${version}/SE${replaceStrings [ "." ] [ "" ] version}.zip";

```suggestion
    url = "https://github.com/SubtitleEdit/subtitleedit/releases/download/${version}/SE${lib.replaceStrings [ "." ] [ "" ] version}.zip";
```
