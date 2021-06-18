From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: asciidoctor: add bibtex support
Date: Fri, 18 Jun 2021 21:56:31 +0000
Message-ID: <106364.c864292831@nixpkgs.nixlore.dev>
In-Reply-To: <106364@nixpkgs.nixlore.dev>
References: <106364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106364#issuecomment-864292831
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I learn from https://github.com/NixOS/nixpkgs/pull/106971 that this issue is not so hard to tackle - just add:

```diff
diff --git i/pkgs/tools/typesetting/asciidoctor/Gemfile w/pkgs/tools/typesetting/asciidoctor/Gemfile
index 702dabee2e0..3aaea5bdf5a 100644
--- i/pkgs/tools/typesetting/asciidoctor/Gemfile
+++ w/pkgs/tools/typesetting/asciidoctor/Gemfile
@@ -1,5 +1,8 @@
 source 'https://rubygems.org'
 gem 'asciidoctor'
+gem 'asciidoctor-bibtex'
 gem 'asciidoctor-diagram'
 gem 'asciidoctor-pdf'
 gem 'asciidoctor-epub3'
```

And run:

```
nix-shell maintainers/scripts/update.nix --argstr package asciidoctor
```

And seeing that this is so easy, I wonder why not add more extensions to asciidoctor's runtime, but this is of course at the price of closure size. @nicknovitski and @yacinehmito what do you think? We could also have a separate `asciidoctor-with-extensions` attribute with more gems at the runtime of it...
