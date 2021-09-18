From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: writeResholve and writeResholveBin
Date: Sat, 18 Sep 2021 16:23:25 +0000
Message-ID: <138442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138442
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I often end up using [`writeShellScript` and `writeShellScriptBin`](https://github.com/NixOS/nixpkgs/blob/325b91c372a5984fd783e443b2b01ce7409c7ad4/pkgs/build-support/trivial-builders.nix#L200-L250) for adhoc scripts in my NixOS config or even for quick tools in packages. I thought it would be useful to have `writeResholve` and `writeResholveBin`. I started writing these out but ran into a couple of problems with reusing the current `resholvePackage` framework.

- Requires a `version` which is annoying for this kind of thing.
- Doesn't support a top-level output.

I got the following very quick prototype working, but it would be hard to extend this to `writeResholve` due to the second point above.

```nix
writeResholveBin =
	pname:
	{
		version ? "none",

		fake ? { external = []; },
		inputs ? [],
		interpreter ? "${pkgs.zsh}/bin/zsh",
	}:
	script: pkgs.resholvePackage {
		inherit pname version;

		src = null;
		dontUnpack = true;

		solutions = {
			default = {
				scripts = [ "bin/${pname}" ];
				inherit fake inputs interpreter;
			};
		};

		installPhase = ''
			install -D ${
				pkgs.writeText
					"${pname}-pre-resholve"
					"#!${interpreter}\n${script}"
			} $out/bin/${pname}
		'';
	};
```

I wonder if it would be possible to extract a simple function that takes a derivation and applies resholve solutions to the specified paths. This would allow easily mapping to either the top-level or bin directory case.

cc @abathur

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138442
