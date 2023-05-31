From: "anpin" <anpin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Wed, 31 May 2023 08:28:59 +0000
Message-ID: <223593.c1569734390@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1569734390
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GenericNerdyUsername I'm not sure what you mean by that. 

I had issues with additional steps for a plugin such as below ([PR draft](https://github.com/NixOS/nixpkgs/blob/fe82aefa6fcc123d5b5b91e00ccf93cbe24a0230/pkgs/applications/editors/jetbrains/plugins/specialPlugins.nix#L67))
```
"20540" = {
    nativeBuildInputs = [ autoPatchelfHook ];
    buildInputs = [ stdenv.cc.cc.lib codeium ];
    postInstall = ''
      mkdir -p $out/bin
      ln -s ${codeium}/bin/codeium_language_server $out/bin/language_server_linux_x64
    '';
  };
```
Without the patch `preInstall` or `postInstall` won't be executed. 

If instead  I use `buildPhase` it would fail with `mkdir: cannot create directory ‘$out’: File exists`.

Thus the patch I suggested above has two major changes: it uses `mkdir -p` and  it invokes hooks for `preInstall` and `postInstall`
