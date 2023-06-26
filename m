From: "Ch1keen" <Ch1keen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronin: 2.0.1 -> 2.0.3
Date: Mon, 26 Jun 2023 14:16:09 +0000
Message-ID: <236278.c1607588817@nixpkgs.nixlore.dev>
In-Reply-To: <236278@nixpkgs.nixlore.dev>
References: <236278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236278#issuecomment-1607588817
X-GitHub-Login: Ch1keen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing special. To see the directory structure,

```bash
ls .
ls lib/ronin/code/asm/
```

To see the code is patched,

```bash
sed -n -e 467,480p lib/ronin/code/asm/program.rb
```

and it seems correctly patched.

```
          YASM::Command.run(
  command_path: '/nix/store/rms3655yvp93wi64mn7p6jlxa4kc7l2s-yasm-1.3.0/bin/yasm',
            file:          source.path,
            parser:        parser,
            target:        @arch,
            output_format: format,
            output:        output
          )

          return output
        end

        protected

```

To see `yasm` is executable,

```bash
${lib.makeBinPath [ yasm ]}/yasm; false
```

and yes, it says `yasm: no input specified`.

Note: I run `nix-shell -I nixpkgs=. -p ronin ruby --pure`

Note 2: Below is (almost) full code.
```nix
{ lib, bundlerApp, bundlerUpdateScript, makeWrapper, defaultGemConfig, yasm }:

bundlerApp {
  ...
  gemConfig = defaultGemConfig // {
    ronin-code-asm = attrs: {
      dontBuild = false;
      postPatch = ''
        echo "TO SEE THE FINE GRAIN"
        echo $out
        ls .
        ls lib/ronin/code/asm/
        # $ rg -i yasm
        # lib/ruby/gems/3.1.0/gems/ronin-code-asm-1.0.0/lib/ronin/code/asm/program.rb
        # 467:          YASM::Command.run(

        #substituteInPlace $out/${attrs.ruby.gemPath}/gems/${attrs.gemName}-${attrs.version}/lib/ronin/code/asm/program.rb \
        substituteInPlace lib/ronin/code/asm/program.rb \
          --replace "YASM::Command.run(" "YASM::Command.run(
          command_path: '${lib.makeBinPath [ yasm ]}/yasm',"

        sed -n -e 467,480p lib/ronin/code/asm/program.rb
        ${lib.makeBinPath [ yasm ]}/yasm; false
      '';
    };
  };

  buildInputs = [ makeWrapper ];

  postBuild = ''
    ...
#rg -i "command 'yasm'" lib/ruby/gems/3.1.0/gems/ruby-yasm-0.3.0/
#    substituteInPlace $out/lib/ruby/gems/3.1.0/gems/ruby-yasm-0.3.0/lib/yasm/command.rb
#      --replace "command 'yasm'" "command ${lib.makeBinPath [ yasm ]}/bin/yasm"
  '';
}
```
