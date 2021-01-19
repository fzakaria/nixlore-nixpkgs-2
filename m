From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivelytracker: init at unstable-2020-02-10
Date: Tue, 19 Jan 2021 16:40:43 +0000
Message-ID: <95797.rc560319462@nixpkgs.nixlore.dev>
In-Reply-To: <95797.rc559763182@nixpkgs.nixlore.dev>
References: <95797@nixpkgs.nixlore.dev> <95797.rc559763182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95797#discussion_r560319462
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hivelytracker/default.nix b/pkgs/applications/audio/hivelytracker/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    wrapProgram $out/bin/hivelytracker \
> +      --run "cd $out/share/hivelytracker"
> +
> +    # Also install the hvl2wav tool
> +    install -Dm755 hvl2wav/hvl2wav $out/bin/hvl2wav
> +  '';
> +
> +  meta = with stdenv.lib; {

[doc: add "prefer lib over stdenv.lib" convention ](https://github.com/NixOS/nixpkgs/commit/c06b2b3d671da4847f950e7e9041920b40eca0bf)
[Deprecate use of stdenv.lib across Nixpkgs](https://github.com/NixOS/nixpkgs/issues/108938)
