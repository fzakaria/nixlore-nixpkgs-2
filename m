From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Tue, 26 Jan 2021 22:47:28 +0000
Message-ID: <110398.c767878073@nixpkgs.nixlore.dev>
In-Reply-To: <110398@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#issuecomment-767878073
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i could reproduce your error by unsetting some environment variables:

``` bash
unset GIO_EXTRA_MODULES     
unset XDG_DATA_DIRS         
```
The former was not included in my inital fix, because i created the wrapper in the install phase, but the glib hook populates the wrapper aguments in the preFixup phase. 

I also tested scenic-view in that environment but it does not seem to require wrapping.

On a side note if I interpret [the 4. point in this nixpkgs manual paragraph](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues) libraries could be packaged in a way, that they do not require wrapping of packages which depend on them. So maybe this could also be fixed in the [openjfx derivation](https://github.com/NixOS/nixpkgs/blob/nixos-20.09/pkgs/development/compilers/openjdk/openjfx/14.nix) by hardcoding the gSettings path there, but I don't know enough about gtk and the openjfx build to know if that would be feasible.
