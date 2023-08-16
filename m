From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: init at 1.1.1
Date: Wed, 16 Aug 2023 10:21:16 +0000
Message-ID: <248972.rc1295689493@nixpkgs.nixlore.dev>
In-Reply-To: <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
References: <248972@nixpkgs.nixlore.dev> <248972.patch.0824756d056e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248972#discussion_r1295689493
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix b/pkgs/applications/system/coolercontrol/coolercontrol-gui.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  preFixup = ''
> +    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
> +  '';
> +
> +  meta = meta // {
> +    description = "${meta.description} (GUI)";
> +  };

Aaaaand we should explicitly set `meta.mainProgram` for these, new expectation by `lib.getExe`:
```
nix-repl> lib.getExe coolercontrol.coolercontrold
trace: warning: getExe: Package "coolercontrold-0.17.0" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, specify the full path to the program, such as "${lib.getBin foo}/bin/bar".
"/nix/store/yklmyax42ckzflkpx0w288vp2pz6wpia-coolercontrold-0.17.0/bin/coolercontrold"
```

```suggestion
    mainProgram = "coolercontrol";
  };
```
