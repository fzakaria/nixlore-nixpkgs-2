From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] littlegptracker: init at unstable-2019-04-14
Date: Wed, 19 Aug 2020 12:46:01 +0000
Message-ID: <91766.rc473000713@nixpkgs.nixlore.dev>
In-Reply-To: <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
References: <91766@nixpkgs.nixlore.dev> <91766.patch.e20e2d4e740a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91766#discussion_r473000713
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/littlegptracker/default.nix b/pkgs/applications/audio/littlegptracker/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    '';
> +    homepage = "http://www.littlegptracker.com/";
> +    downloadPage = "http://www.littlegptracker.com/download.php";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;
> +    # Cannot recognize Foundation, help appreciated
> +    broken = stdenv.isDarwin;

`projects/osx_rules`'s linker invocation doesn't look for the Foundation framework:

```make
$(CXX) $(LDFLAGS) -arch i386 -framework SDL -framework Cocoa -framework Carbon -o $@ $(OFILES) $(LIBS)
```

Looking through Nixpkgs, maybe this will help?

```nix
NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-framework CoreFoundation";
```
