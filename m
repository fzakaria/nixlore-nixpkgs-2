From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i2pd module options map to outdated configuration, has no extraConfig or configFile option
Date: Sun, 23 Jul 2023 14:27:43 +0000
Message-ID: <228182.c1646853631@nixpkgs.nixlore.dev>
In-Reply-To: <228182@nixpkgs.nixlore.dev>
References: <228182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228182#issuecomment-1646853631
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have already refactored this module [here](https://github.com/NixOS/nixpkgs/pull/225601) with addition of some new features (optional enumerators for indexed parameters like `bandwidth`, config validation by actual `i2pd` executable, runtime  secrets passing, etc.). But @edwtjo seems to be busy ever since.

You can help advance this PR by testing it and leaving your review:

```nix
$ cat configuration.nix
{ inputs, pkgs, ... }:

let
  # With flakes
  i2pd_override = inputs.i2pd_override;
  # Without flakes
  i2pd_override = pkgs.fetchFromGitHub {
    owner = "one-d-wide";
    repo = "nixpkgs";
    rev = "363360f33bbd379dda3a38eda0ede0d3330667e4";
    sha256 = "sha256-0fv/oHtM7at5/bUgiVlog+CYBPAm7xDGK/Hk0axY+gY=";
  };
in
{
  ...
  # Override `i2pd` module
  disabledModules = [ "services/networking/i2pd.nix" ];
  imports = [ "${i2pd_override}/nixos/modules/services/networking/i2pd.nix" ];
  ...
}

$ cat flake.nix
inputs = {
  ...
  i2pd_override = {
    url = "github:one-d-wide/nixpkgs/i2pd-refactor-freeform";
    flake = false;
  };
  ...
}
```

Then rebuild your system and type `man configuration.nix` to list availible options.

I added support for free-formed configuration (RFC42), so all official options are now directly accessible with automatic validation!
