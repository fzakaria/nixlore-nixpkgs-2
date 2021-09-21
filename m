From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pipe-viewer: init at 0.1.4
Date: Tue, 21 Sep 2021 11:18:18 +0000
Message-ID: <136119.r759606056@nixpkgs.nixlore.dev>
In-Reply-To: <136119@nixpkgs.nixlore.dev>
References: <136119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136119#pullrequestreview-759606056
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks, we're getting close! 🙏 I'd suggest using a `perlEnv` pattern to keep all Perl dependencies in their own derivation/environment if at all possible, something like

```nix
{ perl
, buildPerlModule
, withGtk3 ? false 
, ...
}:
let
  perlEnv = perl.withPackages(ps: with ps; [
    AnyURIEscape
    DataDump
    Encode
    ...
  ] ++ lib.optionals withGtk3 [ FileShareDir Gtk3 ]);
in
buildPerlModule rec {
  ...
  buildInputs = [ perlEnv ];
  ...
}
```
