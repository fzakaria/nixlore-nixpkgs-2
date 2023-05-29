From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Mon, 29 May 2023 14:33:33 +0000
Message-ID: <223593.c1567217537@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1567217537
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi, I'm trying to use this PR to wrap `codeium` extension. it requires proprietary language server (just like copilot does) at `~/.local/share/JetBrains/Rider2023.1/codeium/{somehash}/language_server_linux_x64` which I'm currently linking manually.

Is there a way to find the plugin destination path during `installPhase`/`buildPhase`? I  would like to add something like below to the `specialPlugins.nix` to simplify installation 
```
   
  "20540" = {
    nativeBuildInputs = [ autoPatchelfHook ];
    buildInputs = [ stdenv.cc.cc.lib codeium ];
    buildPhase = ''
      ln -sf ${pkgs.codeium}/bin/codeium_language_server ${pluginDestinationPath}/language_server_linux_x64"
    '';
  };
    '';
```
