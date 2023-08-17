From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclear: 0.6.27 -> 0.6.30
Date: Thu, 17 Aug 2023 19:05:42 +0000
Message-ID: <249097.rc1297628723@nixpkgs.nixlore.dev>
In-Reply-To: <249097.rc1297621191@nixpkgs.nixlore.dev>
References: <249097@nixpkgs.nixlore.dev> <249097.rc1297621191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249097#discussion_r1297628723
X-GitHub-Login: NotAShelf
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

would that go in the fixup phase?

something like

```nix
fixupPhase = ''
  ln -s $out/${pname}-${version} ${pname}
'';
```
