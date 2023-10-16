From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Mon, 16 Oct 2023 11:19:07 +0000
Message-ID: <259855.rc1360505423@nixpkgs.nixlore.dev>
In-Reply-To: <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.patch.5b38e9fe1310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1360505423
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    homepage = "https://github.com/xpipe-io/${pname}";
> +    downloadPage = "https://github.com/xpipe-io/${pname}/releases/latest";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    changelog = "https://github.com/xpipe-io/${pname}/releases/tag/${version}";
> +    license = [ licenses.asl20 licenses.unfree ];
> +    maintainers = with maintainers; [ crschnick ];
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    mainProgram = "${pname}";

These string interpolations are unnecessary. Same goes for the stuff in the desktop item.

```suggestion
    mainProgram = pname;
```
