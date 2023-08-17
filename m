From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.27 -> 0.6.30
Date: Thu, 17 Aug 2023 18:57:14 +0000
Message-ID: <249097.rc1297621191@nixpkgs.nixlore.dev>
In-Reply-To: <249097.patch.ccffaecb98a6@nixpkgs.nixlore.dev>
References: <249097@nixpkgs.nixlore.dev> <249097.patch.ccffaecb98a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249097#discussion_r1297621191
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nuclear/default.nix b/pkgs/applications/audio/nuclear/default.nix
> @@ -1,33 +1,34 @@
> [...]
> -  }
> +  meta = with lib; {
> +    description = "Streaming music player that finds free music for you";
> +    homepage = "https://nuclear.js.org/";
> +    license = licenses.agpl3Plus;
> +    maintainers = [ maintainers.NotAShelf ];
> +    platforms = [ "x86_64-linux" ];
> +    mainProgram = "${pname}-${version}";

Weird that the binary name includes the version, create a symlink from it to `nuclear` so updates don't break and the desktop file works.

```suggestion
    mainProgram = "nuclear";
```
