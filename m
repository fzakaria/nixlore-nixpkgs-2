From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exaile: add python3 to PATH
Date: Sun, 08 May 2022 03:42:35 +0000
Message-ID: <169494.rc867430129@nixpkgs.nixlore.dev>
In-Reply-To: <169494.patch.dfe7316a3329@nixpkgs.nixlore.dev>
References: <169494@nixpkgs.nixlore.dev> <169494.patch.dfe7316a3329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169494#discussion_r867430129
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      wrapProgram $out/bin/exaile \
>        --set PYTHONPATH $PYTHONPATH \
> -      ${lib.optionalString streamripperSupport "--prefix PATH : ${lib.makeBinPath [ streamripper ]}"}
> +      --prefix PATH : ${lib.makeBinPath ([ python3 ] ++ lib.lists.optional streamripperSupport streamripper) }

```suggestion
      --prefix PATH : ${lib.makeBinPath ([ python3 ] ++ lib.optionals streamripperSupport [ streamripper ]) }
```
