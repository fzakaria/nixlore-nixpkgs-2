From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Sun, 03 Jan 2021 17:53:17 +0000
Message-ID: <95797.rc551035328@nixpkgs.nixlore.dev>
In-Reply-To: <95797.rc550810847@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.rc550810847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r551035328
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hivelytracker/default.nix b/pkgs/applications/audio/hivelytracker/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +      games. AHX was designed to create a very SID-like sound on the Amiga.
> +
> +      HivelyTracker can import and export modules and instruments in the AHX
> +      format, but it also improves on AHX in several ways and therefore has
> +      its own instrument and module formats.
> +    '';
> +    license = licenses.bsd3;
> +    platforms = platforms.all;

I think broken is better in this case, since according to the manual:
* platforms is all platforms where the package _should_ work ("is supported"), and hyvelytracker is supposed to work on darwin too (there's even a xcode project file)
* broken is all platforms where the package should work but doesn't, as is happening here

and hydra won't try to build it anyway if it's marked as broken
