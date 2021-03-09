From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: cannot determine cargoSha256
Date: Tue, 09 Mar 2021 06:39:29 +0000
Message-ID: <107070.c793457111@nixpkgs.nixlore.dev>
In-Reply-To: <107070@nixpkgs.nixlore.dev>
References: <107070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107070#issuecomment-793457111
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikpikpikpik-123, this actually doesn't work. During a build, its still referencing the old version somewhere that I can't seem to override. Following the threads advice the following overlay should work, but doesn't:
```nix
final: prev:
let
  pname = "pijul";
  version = "1.0.0-alpha.48";
  name = "${pname}-${version}";

  src = prev.fetchCrate {
    inherit version pname;
    sha256 = "sha256-L9LoyZ3wrEYJq/W8bL7RfGTc+IIlGdHvlUJyW4wpXyc=";
  };
in
{
  pijul = prev.pijul.overrideAttrs (drv: {
    inherit src version;

    cargoDeps = drv.cargoDeps.overrideAttrs (prev.lib.const {
      inherit src;
      name = "${name}-vendor.tar.gz";
      outputHash = "sha256-PmlZFT+E/NGDq0EneImwoZr7qyp+ptlxH/dabGeZDjQ=";
    });
  });
}
```

It fails with the following:
```console
error: --- Error ----------------------------------------------------------------- nix
builder for '/nix/store/g82pqh35r3wblfy9pw59qlxddfwiz2qm-pijul-1.0.0-alpha.48.drv' failed with exit code 1; last 7 log lines:
  unpacking sources
  unpacking source archive /nix/store/5px1np78xvckbj7yp5a4zvmjvarl983g-pijul-1.0.0-alpha.48.tar.gz
  source root is pijul-1.0.0-alpha.48.tar.gz
  unpacking source archive /nix/store/41a7lm0ibji2jgp3fnx8kgg0d1igmqlm-pijul-1.0.0-alpha.48-vendor.tar.gz
  setting SOURCE_DATE_EPOCH to timestamp 1615263615 of file pijul-1.0.0-alpha.48.tar.gz/src/repository/unix_lock.rs
  patching sources
  /nix/store/npdq5pilrfsklvhx0ws44lykc1rl1i66-stdenv-linux/setup: line 81: pushd: ../pijul-0.12.0-vendor.tar.gz/thrussh/: No such file or directory
```

The last line shows a reference to the previous version 0.12.0 even though the version has been overriden to v1.0.0-alpha.48
