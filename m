From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordbook: init at unstable-2022-11-02
Date: Thu, 03 Nov 2022 00:40:17 +0000
Message-ID: <194581.rc1012407302@nixpkgs.nixlore.dev>
In-Reply-To: <194581.patch.242949ca5f47@nixpkgs.nixlore.dev>
References: <194581@nixpkgs.nixlore.dev> <194581.patch.242949ca5f47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194581#discussion_r1012407302
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wordbook/default.nix b/pkgs/applications/misc/wordbook/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    pygobject3
> +  ];
> +
> +  dontWrapGApps = true;
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(--prefix PATH ":" \
> +      "${lib.makeBinPath [ espeak-ng ]}" "''${gappsWrapperArgs[@]}")

```suggestion
    makeWrapperArgs+=(
      --prefix PATH ":" "${lib.makeBinPath [ espeak-ng ]}"
      "''${gappsWrapperArgs[@]}"
    )
```
