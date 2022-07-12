From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] darkman: init at 1.3.1
Date: Tue, 12 Jul 2022 04:28:30 +0000
Message-ID: <181164.rc918536804@nixpkgs.nixlore.dev>
In-Reply-To: <181164.patch.f8f58a16dbfe@nixpkgs.nixlore.dev>
References: <181164@nixpkgs.nixlore.dev> <181164.patch.f8f58a16dbfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181164#discussion_r918536804
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/darkman/default.nix b/pkgs/applications/misc/darkman/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  buildPhase = ''
> +    make build
> +  '';
> +
> +  installPhase = ''
> +    make DESTDIR=$out PREFIX=/ install
> +  '';
> +

You can also add an update script if you want to get notified about new tags in the repo: (nix-update-script needs to be in the arguments on top)

```suggestion
  passthru.updateScript = nix-update-script {
    attrPath = pname;
  };
```
