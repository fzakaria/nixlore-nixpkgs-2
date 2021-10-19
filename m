From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q4wine: init at 1.3.13
Date: Tue, 19 Oct 2021 01:52:59 +0000
Message-ID: <142087.rc731433316@nixpkgs.nixlore.dev>
In-Reply-To: <142087.patch.096c956ef732@nixpkgs.nixlore.dev>
References: <142087@nixpkgs.nixlore.dev> <142087.patch.096c956ef732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142087#discussion_r731433316
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/q4wine/default.nix b/pkgs/applications/misc/q4wine/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];
> +
> +  # Add runtime deps.
> +  postInstall = ''
> +    wrapProgram $out/bin/q4wine \
> +      --prefix PATH : ${lib.makeBinPath [ icoutils wget fuseiso wine sudo which ]}

```suggestion
      --prefix PATH : ${lib.makeBinPath [ icoutils wget fuseiso wine which ]}
```
Adding sudo as a dependency won't do much if it isn't setup, I think it's better to just rely on the user having it installed/aliases set up. 
Feel free to not apply this if you don't think it's applicable here
