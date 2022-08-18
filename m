From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at 2.1.2
Date: Thu, 18 Aug 2022 10:51:38 +0000
Message-ID: <187148.rc948982955@nixpkgs.nixlore.dev>
In-Reply-To: <187148.patch.9ba64cc54fd8@nixpkgs.nixlore.dev>
References: <187148@nixpkgs.nixlore.dev> <187148.patch.9ba64cc54fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187148#discussion_r948982955
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tessen/default.nix b/pkgs/applications/misc/tessen/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    wl-clipboard
> +    wtype
> +  ];
> +
> +  fixupPhase = ''
> +    patchShebangs $out/bin
> +    wrapProgram $out/bin/tessen --prefix PATH : ${wrapperPath}
> +  '';

The `wrapperPath` shouldn't be a part of the derivation set. Try this instead:
```suggestion
  fixupPhase = let
    wrapperPath = lib.makeBinPath [
      backend
      libnotify
      pass
      wl-clipboard
      wtype
    ];
  in ''
    patchShebangs $out/bin
    wrapProgram $out/bin/tessen --prefix PATH : ${wrapperPath}
  '';
```
