From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kime: init at 2.5.2
Date: Sat, 17 Apr 2021 15:24:13 +0000
Message-ID: <119058.rc615267478@nixpkgs.nixlore.dev>
In-Reply-To: <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
References: <119058@nixpkgs.nixlore.dev> <119058.patch.7ba68694a046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119058#discussion_r615267478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/kime/default.nix b/pkgs/tools/inputmethods/kime/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  };
> +
> +  # Replace autostart path
> +  patchPhase = ''
> +    runHook prePatch
> +    sed -i "s|/usr/bin/kime|$out/bin/kime|" res/kime.desktop
> +    runHook postPatch
> +  '';

```suggestion
  postPatch = ''
    subsituteInPlace res/kime.desktop --replace "/usr/bin/kime" "$out/bin/kime"
  '';
```
