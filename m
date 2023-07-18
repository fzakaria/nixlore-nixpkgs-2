From: "ldub" <ldub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] writeTextFile: support `preInstall`, `postInstall`, `doInstallCheck`, and `installCheckPhase` attributes via `derivationArgs`
Date: Tue, 18 Jul 2023 17:27:16 +0000
Message-ID: <243023.c1640659926@nixpkgs.nixlore.dev>
In-Reply-To: <243023@nixpkgs.nixlore.dev>
References: <243023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243023#issuecomment-1640659926
X-GitHub-Login: ldub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in my case, it would be useful to put the text processing (argbash stuff) in preInstall and change writeShellApplication's modifications (below) to postInstall

```
      text = ''
        #!${runtimeShell}
        set -o errexit
        set -o nounset
        set -o pipefail
      '' + lib.optionalString (runtimeInputs != [ ]) ''

        export PATH="${lib.makeBinPath runtimeInputs}:$PATH"
      '' + ''

        ${text}
      '';
```

that way argbash is execute on the raw input, and the modifications to set the shell and shell options are prepended after the argbash stuff is done
