From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tessen: init at 2.1.2
Date: Fri, 26 Aug 2022 09:20:08 +0000
Message-ID: <187148.rc955846277@nixpkgs.nixlore.dev>
In-Reply-To: <187148.patch.9ba64cc54fd8@nixpkgs.nixlore.dev>
References: <187148@nixpkgs.nixlore.dev> <187148.patch.9ba64cc54fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187148#discussion_r955846277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tessen/default.nix b/pkgs/applications/misc/tessen/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      pass
> +      wl-clipboard
> +      wtype
> +    ];
> +  in ''
> +    patchShebangs $out/bin
> +    wrapProgram $out/bin/tessen --prefix PATH : ${wrapperPath}
> +  '';

```suggestion
  postFixup = ''
    wrapProgram $out/bin/tessen --prefix PATH : ${lib.makeBinPath [ rofi libnotify pass wl-clipboard wtype ]}
  '';
```
IIRC then fixupPhase should fix the shebangs already if we don't overwrite it.
