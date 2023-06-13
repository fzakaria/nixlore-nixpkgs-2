From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Tue, 13 Jun 2023 15:06:02 +0000
Message-ID: <236278.c1589499044@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1589499044
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some time patching and trying to build battery-included `ronin-code-asm` by including `yasm` binary. This is what I know and what I tried.

0. It is possible to specify the path of `yasm`, giving it as a function parameter. I asked to maintainer of the project and they confirmed.

1. Use `makeWrapper`. It worked without any pain, but it worked only in `ronin irb`. Not as a library.

2. Use `substituteInPlace` in `postInstall` hook. It seems [it's possible](https://nixos.org/manual/nixpkgs/stable/#developing-with-ruby) to patch `ruby-code-asm` gem while building `ronin`. (See #Gem-specific configurations and workarounds)
  ```nix
  gemConfig = defaultGemConfig // {
    ronin-code-asm = attrs: {
      postInstall = ''
        # There is only one matching if you search the whole code including `YASM::Command.run` method.
        substituteInPlace $out/${attrs.ruby.gemPath}/gems/${attrs.gemName}-${attrs.version}/lib/ronin/code/asm/program.rb \
          --replace "YASM::Command.run(" "YASM::Command.run(
            command_path: '${lib.makeBinPath [ yasm ]}/yasm',"
      '';
    };
  };
  ```

3. Use `substituteInPlace` in `postPatch` hook.
  ```nix
  gemConfig = defaultGemConfig // {
    ronin-code-asm = attrs: {
      dontBuild = false;
      postPatch = ''
        substituteInPlace lib/ronin/code/asm/program.rb \
          --replace "YASM::Command.run(" "YASM::Command.run(
            command_path: '${lib.makeBinPath [ yasm ]}/yasm',"
      '';
    };
  };
  ```

Note: Method 2 and 3 didn't worked. The best way to use `ronin-code-asm` is still `nix-shell -p ronin yasm`.
