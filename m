From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepad-next: init at 0.5.1
Date: Thu, 05 May 2022 18:51:37 +0000
Message-ID: <169039.rc866216337@nixpkgs.nixlore.dev>
In-Reply-To: <169039.patch.ae900be6c483@nixpkgs.nixlore.dev>
References: <169039@nixpkgs.nixlore.dev> <169039.patch.ae900be6c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169039#discussion_r866216337
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepad-next/default.nix b/pkgs/applications/editors/notepad-next/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  #  https://github.com/dail8859/NotepadNext/blob/master/doc/Building.md
> +  #  https://github.com/dail8859/NotepadNext/issues/99
> +  buildPhase = ''
> +    mkdir -p $out/bin $out/share/applications
> +    substituteInPlace ./src/NotepadNext/NotepadNext.pro --replace /usr $out
> +    mkdir build
> +    cd build
> +    qmake ../src/NotepadNext.pro

This can be done via
``` nix
{
  nativeBuildInputs = [ qmake ];
  qmakeTargets = [ "src/NotepadNext.pro" ];
}
```

If you also move the `substituteInPlace` into `postPatch`, you don't even need a custom `buildPhase` :)
