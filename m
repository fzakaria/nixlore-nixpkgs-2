From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] New commander x16 emulator
Date: Thu, 28 Jan 2021 16:10:44 +0000
Message-ID: <111000.rc566217322@nixpkgs.nixlore.dev>
In-Reply-To: <111000.rc566123087@nixpkgs.nixlore.dev>
References: <111000@nixpkgs.nixlore.dev> <111000.rc566123087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111000#discussion_r566217322
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/commander-x16/emulator.nix b/pkgs/misc/emulators/commander-x16/emulator.nix
> @@ -0,0 +1,39 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    install -D --mode 755 --target-directory $out/bin/ x16emu
> +    install -D --mode 444 --target-directory $out/share/doc/${pname} README.md
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

Usually, meta is the last attribute.
However, in the rare cases when `passthru` is used, it comes last.

(The idea of passthru here is in the case someone creates a wrapping script encapsulating the emulator and the rom; according to the upstream site, they are updated at the same time, and older ROMs may not work with newer emulators.)
