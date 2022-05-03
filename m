From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: run-scaled no longer works
Date: Tue, 03 May 2022 10:33:15 +0000
Message-ID: <122159.c1115953071@nixpkgs.nixlore.dev>
In-Reply-To: <122159@nixpkgs.nixlore.dev>
References: <122159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122159#issuecomment-1115953071
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still an issue. simply running `xpra start` throws the `SyntaxError`

> making the `xpra` executable a bash/python polyglot

nice : )
```nix
{
  xpraPatched = xpra.overridePythonAttrs (old: {
    # https://github.com/NixOS/nixpkgs/issues/122159
    postFixup = ''
      cat >$out/bin/xpra.polyglot <<EOF
      $(head -n1 $out/bin/xpra)
      # polyglot: bash + python
      """:"
      # bash
      $(tail -n +2 $out/bin/xpra)
      exit
      """
      # python
      $(cat $out/bin/.xpra-wrapped)
      EOF
      mv $out/bin/xpra.polyglot $out/bin/xpra
      chmod +x $out/bin/xpra
    '';
  });
```
