From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exact-audio-copy: init at 1.6.0
Date: Mon, 03 Oct 2022 18:41:07 +0000
Message-ID: <194019.rc986109416@nixpkgs.nixlore.dev>
In-Reply-To: <194019.rc985229956@nixpkgs.nixlore.dev>
References: <194019@nixpkgs.nixlore.dev> <194019.rc985229956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194019#discussion_r986109416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exact-audio-copy/default.nix b/pkgs/applications/audio/exact-audio-copy/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +, use64 ? false
> +}:
> +
> +let
> +  pname = "exact-audio-copy";
> +
> +  eac_exe = fetchurl {
> +    url = "http://www.exactaudiocopy.de/eac-1.6.exe";

```suggestion
    url = "http://www.exactaudiocopy.de/eac-${lib.versions.majorMinor version}.exe";
```
You mean this?
