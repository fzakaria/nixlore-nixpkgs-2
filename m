From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgnord: init at 0.1.10
Date: Wed, 11 Jan 2023 13:06:24 +0000
Message-ID: <208333.rc1066969090@nixpkgs.nixlore.dev>
In-Reply-To: <208333.rc1059488315@nixpkgs.nixlore.dev>
References: <208333@nixpkgs.nixlore.dev> <208333.rc1059488315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208333#discussion_r1066969090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/wgnord/default.nix b/pkgs/applications/networking/wgnord/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 ${pname} -t $out/bin/
> +    install -Dm 644 countries.txt -t $out/share/
> +    install -Dm 644 countries_iso31662.txt -t $out/share/
> +    wrapProgram $out/bin/${pname} --prefix PATH : ${lib.makeBinPath [
> +      coreutils

> Can you elaborate on what you mean? Nixos is the one that works ootb, so I am unclear what "add[ing] them to nixos installation" does to resolve the issue, or do you mean the "nix install" should setup PATH to contain everything in stdenv?

It should be expected that any those packages exist on any system and they are the nix version.
Also soon as programs execute other programs like terminals or shells it is impossible to get this right because then the nix version is always preferred. 

----

Wrapping every package in a manual way is definitely not the solution to this. This must be solved globally otherwise we get stuck in a micro managing rabbit hole.
