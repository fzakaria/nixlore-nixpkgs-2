From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wxpython fails to build
Date: Fri, 04 Mar 2022 13:48:02 +0000
Message-ID: <148300.c1059176815@nixpkgs.nixlore.dev>
In-Reply-To: <148300@nixpkgs.nixlore.dev>
References: <148300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148300#issuecomment-1059176815
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an answer here, just in case it helps someone. I had to change the provider of wxpython to "nixpkgs" as, quite obviously, such a complex package is bound to get better support from a fully featured nixpkgs derivation than an sdist, as long as versions align.

Here is my `env/python.nix`:

```
with (import ./inputs.nix);
mach-nix.mkPython {
  requirements = builtins.readFile ./requirements.txt;

  providers.wxpython = "nixpkgs";

  _.jupyter.postInstall = ''
    rm $out/lib/python3.7/site-packages/__pycache__/jupyter.cpython-37.pyc
    rm $out/lib/python3.7/site-packages/jupyter.py
  '';
}
```

where the jupyter part may or may not be useful to you.
