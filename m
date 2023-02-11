From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subtitleedit: init at 3.6.11
Date: Sat, 11 Feb 2023 21:07:33 +0000
Message-ID: <215877.rc1103697431@nixpkgs.nixlore.dev>
In-Reply-To: <215877.patch.6c07e1b78c5a@nixpkgs.nixlore.dev>
References: <215877@nixpkgs.nixlore.dev> <215877.patch.6c07e1b78c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215877#discussion_r1103697431
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/subtitleedit/default.nix b/pkgs/applications/video/subtitleedit/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  version = "3.6.11";
> +
> +  src = fetchzip {
> +    url = concatStringsSep "/" [
> +      "https://github.com/SubtitleEdit/subtitleedit/releases/download"
> +      version
> +      "SE${concatStrings (splitVersion version)}.zip"
> +    ];

```suggestion
    url = "https://github.com/SubtitleEdit/subtitleedit/releases/download/${version}/SE${lib.replaceStrings [ "." ] [ "" ] version}.zip";
```
