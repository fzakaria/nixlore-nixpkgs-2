From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Thu, 02 Jun 2022 00:32:51 +0000
Message-ID: <149812.c1144285380@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1144285380
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed this issue with Qt application by applying this hack to NixOS configuration:

``` nix
{ pkgs, lib, ...  }:
let
  missing-gsettings-schemas-fix = builtins.readFile "${pkgs.stdenv.mkDerivation {
    name = "missing-gsettings-schemas-fix";
    dontUnpack = true; # Make it buildable without “src” attribute
    buildInputs = [ pkgs.gtk3 ];
    installPhase = '' printf %s "$GSETTINGS_SCHEMAS_PATH" > "$out" '';
  }}";
in
{
  # Fix for “No GSettings schemas are installed on the system” error
  # that causes Qt application to crash when opening file picker dialog window.
  environment.sessionVariables.XDG_DATA_DIRS = lib.mkAfter [ "${missing-gsettings-schemas-fix}" ];
}
```
