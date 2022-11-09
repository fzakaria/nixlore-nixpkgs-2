From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marksman: init at 2022-12-28
Date: Wed, 09 Nov 2022 18:33:09 +0000
Message-ID: <193682.rc1018286729@nixpkgs.nixlore.dev>
In-Reply-To: <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
References: <193682@nixpkgs.nixlore.dev> <193682.patch.b918af263b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193682#discussion_r1018286729
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/marksman/default.nix b/pkgs/development/tools/marksman/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +      to assist you in writing and maintaining your Markdown documents.
> +      Using LSP protocol it provides completion, goto definition,
> +      find references, rename refactoring, diagnostics, and more.
> +      In addition to regular Markdown, it also supports wiki-link-style
> +      references that enable Zettelkasten-like note taking.
> +    '';
> +    homepage = "https://github.com/artempyanykh/marksman";
> +    license = licenses.mit;

MIT requires:

> The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

Currently this isn't copied into the package:

```console
tlater ~/result $ ls
bin  lib
tlater ~/result $ fd LICENSE .
```

Arguably a problem with their build scripts, I suppose, but let's copy it in, given their license asks for it? Something like

```nix
postInstall = ''
  mkdir -p $out/share/doc
  install -m 0644 LICENSE $out/share/doc/
'';
```

This isn't always upheld in nixpkgs, but it's a tiny amount of effort, so...
