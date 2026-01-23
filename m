From: "moonpiedumplings" <moonpiedumplings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quarto does not work with vscode visual editor mode
Date: Fri, 23 Jan 2026 00:59:42 +0000
Message-ID: <256074.c3787623754@nixpkgs.nixlore.dev>
In-Reply-To: <256074@nixpkgs.nixlore.dev>
References: <256074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256074#issuecomment-3787623754
X-GitHub-Login: moonpiedumplings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I've switched to Asahi and I noticed that my fix doesn't work on arm. It seems that the quarto nix package downloads the x86 javascript of quarto regardless of your actual system architecture, and then it uses Deno from Nix to execute quarto.

As a fix that works on Arm, I have done an override similar to what I did above, but instead I have only patched the installPhase portion. 

```
installPhase = ''
      runHook preInstall

      mkdir -p $out/bin $out/share

      rm -rf bin/tools/*
      rm -rf bin/tools/*

      mkdir bin/tools/aarch64
      mkdir bin/tools/x86_64

      ln -s ${pkgs.lib.makeBinPath [ pkgs.pandoc ]}/pandoc bin/tools/x86_64/pandoc
      ln -s ${pkgs.lib.makeBinPath [ pkgs.pandoc ]}/pandoc bin/tools/aarch64/pandoc

      mv bin/* $out/bin
      mv share/* $out/share

      runHook postInstall
    '';
```

And then visual editor works on Vscode. A different thing about this fix is that it uses Nix's pandoc, instead of Quarto's included pandoc, unlike my previous fix. One fix to the actual package that might work is to symlink pandoc for aarch systems and x86 in the same package.

Another thing would be to patch Quarto or the VSCode extension, whichever is searching for the tools in the wrong place, and make them not do that.
