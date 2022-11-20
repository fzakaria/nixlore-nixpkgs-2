From: "jmgilman" <jmgilman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trival-builders: add pre and post build hooks to runCommandWith
Date: Sun, 20 Nov 2022 22:10:08 +0000
Message-ID: <201844.c1321256477@nixpkgs.nixlore.dev>
In-Reply-To: <201844@nixpkgs.nixlore.dev>
References: <201844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201844#issuecomment-1321256477
X-GitHub-Login: jmgilman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the goal is providing the possibility of adding additional logic to existing invocations of `runCommand` _without_ having to add the the boilerplate `runHook ...` in `buildCommand`. 

For example, the original motivation for this change came from the desire to dynamically modify the `formats.*` functions. By adding an additional argument for passing derivation options, someone could add post/pre build hooks in order to modify the output accordingly. With the current implementation, the functions would also explicitly have to add the `runHook` into the existing command, i.e.:

```
    generate = name: value: pkgs.callPackage ({ runCommand, remarshal }: runCommand name {
      nativeBuildInputs = [ remarshal ];
      value = builtins.toJSON value;
      passAsFile = [ "value" ];
    } ''
      runHook preBuild
      json2yaml "$valuePath" "$out"
      runHook postBuild
    '') {};
```

Perhaps hooks are the wrong tool for the job here. For clarification, my suggestion is to *not* add the other phases because the goal isn't parity with `mkDerivation`, but rather introducing *any* sort of way to dynamically affect `runCommand` outside of mangling the `buildCommand` text.
