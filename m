From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Mon, 07 Dec 2020 08:43:39 +0000
Message-ID: <89775.rc537324199@nixpkgs.nixlore.dev>
In-Reply-To: <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev> <89775.patch.5b91d4ab6574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#discussion_r537324199
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/examples/shell.nix b/pkgs/development/mobile/androidenv/examples/shell.nix
> @@ -0,0 +1,107 @@
> [...]
> +    ndkVersion = android.versions.ndk;
> +    cmakeVersions = [android.versions.cmake];
> +
> +    useGoogleAPIs = true;
> +    includeExtras = android.extras;
> +
> +    # If you want to use a custom repo JSON:
> +    repoJson = ../repo.json;

Let's make the file opt-in:

```suggestion
    #repoJson = ./repo.json;
```
