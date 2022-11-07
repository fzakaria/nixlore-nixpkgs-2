From: "sciyoshi" <sciyoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: use FHS env
Date: Mon, 07 Nov 2022 04:11:26 +0000
Message-ID: <189546.c1305056643@nixpkgs.nixlore.dev>
In-Reply-To: <189546@nixpkgs.nixlore.dev>
References: <189546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189546#issuecomment-1305056643
X-GitHub-Login: sciyoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is indeed possible to fix by upgrading lanterna.jar to the latest version and specifying the `com.googlecode.lanterna.terminal.UnixTerminal.sttyCommand` system property as explained in https://github.com/NixOS/nixpkgs/pull/189546#issuecomment-1236183109. Here's the overlay that works for me:

```
(self: super: {
  filebot = super.filebot.overrideAttrs (old: {
    postPatch =
      let
        lanterna_3_1_1 = builtins.fetchurl {
          url = "https://search.maven.org/remotecontent?filepath=com/googlecode/lanterna/lanterna/3.1.1/lanterna-3.1.1.jar";
          sha256 = "sha256-7zxCeXYW5v9ritnvkwRpPKdgSptCmkT3HJOaNgQHUmQ=";
        };
      in ''
        cp ${lanterna_3_1_1} jar/lanterna.jar
      '';

    installPhase = old.installPhase + ''
      substituteInPlace $out/opt/.filebot.sh-wrapped \
        --replace '-jar "$FILEBOT_HOME/jar/filebot.jar"' '-Dcom.googlecode.lanterna.terminal.UnixTerminal.sttyCommand=${pkgs.coreutils}/bin/stty -jar "$FILEBOT_HOME/jar/filebot.jar"'
    '';
  });
})
```
