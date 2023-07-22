From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fonts: rename fonts.fonts option to fonts.packages, other cleanups
Date: Sat, 22 Jul 2023 19:38:30 +0000
Message-ID: <244332.r1542136382@nixpkgs.nixlore.dev>
In-Reply-To: <244332@nixpkgs.nixlore.dev>
References: <244332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244332#pullrequestreview-1542136382
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems like you forgot some (ignoring the last one, which is a release note):

```
❯ rg "fonts\.fonts"
pkgs/tools/typesetting/tex/texlive/combine.nix
106:    # useful for inclusion in the `fonts.fonts` nixos option or for use in devshells

nixos/modules/services/x11/desktop-managers/pantheon.nix
309:      fonts.fonts = [

nixos/doc/manual/release-notes/rl-2205.section.md
291:- `fonts.fonts` no longer includes ancient bitmap fonts when both `config.services.xserver.enable` and `config.nixpkgs.config.allowUnfree` are enabled.
296:    fonts.fonts = [
```

Also 
https://github.com/NixOS/nixpkgs/tree/87cf8b016d16e2c6de851fd1e52676c0eea54c7b/nixos/modules/services/ttys/kmscon.nix#L114

Also, should we handle this gracefully, with a deprecation message?

And it should be mentioned in the release notes for the next NixOS version, I believe?
