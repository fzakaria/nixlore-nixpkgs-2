From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Docbook to CommonMark Best Practices
Date: Sat, 28 Nov 2020 16:38:26 +0000
Message-ID: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a meta-issue for details about how to convert the manual from DocBook to Markdown. We'll try to update this top post to be the most recent best practices.

## No hard-wrapping

Use editor soft wrapping to edit:

* `visual-line-mode` in Emacs

## Automatically convert DocBook to Markdown
```ShellSession
$ nix-shell -I nixpkgs=channel:nixos-unstable -p pandoc --run 'pandoc -f docbook -t markdown --tab-stop=2 --wrap=none doc/languages-frameworks/ruby.section.xml > doc/languages-frameworks/ruby.section.md'
```
Target format is `markdown` instead of `commonmark` since it allows using extra syntactical extensions.

This can save a lot of work, manual changes are still needed, though.

## Format Markdown with prettier
```ShellSession
$ nix-shell -I nixpkgs=channel:nixos-unstable -p nodePackages.prettier --run 'prettier --prose-wrap never --write doc/languages-frameworks/ruby.section.md'
```
Note that prettier does not support some syntax like admonitions (blocks delimited by `:::`) so you will need to manually correct those if they appear in the document.

## Preserve section anchor links

Match existing DocBook anchors on headers so that links are not broken:
```markdown
# header {#docbook-anchor-name}
```
## Use fenced code blocks instead of indented ones
[Fenced code blocks](https://pandoc.org/MANUAL.html#extension-backtick_code_blocks) allow specifying the used language for syntax highlighting.

### Use ShellSession for shell sessions
````markdown
```ShellSession
$ nix-env -iA hello
```
````

## For now, keep DocBook tags when functionality can't be reproduced
````markdown
```{=docbook}
Put any docbook code here
``
````
```markdown
Using a `shell.nix` as described (see <xref linkend="creating-a-shell"/>) should just work.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105243
