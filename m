From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools buildImage's contents (and config) nukes the prior layer's files for linked directories
Date: Wed, 20 Sep 2023 13:46:43 +0000
Message-ID: <240919.c1727769187@nixpkgs.nixlore.dev>
In-Reply-To: <240919@nixpkgs.nixlore.dev>
References: <240919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240919#issuecomment-1727769187
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in case of Debian starting image I was able to fix this with minimal changes by using the following `copyToRoot` for my simple use case (a static binary, which requires CA certs):
```nix
copyToRoot = pkgs.buildEnv {
  name = "wasmcloud";
  extraPrefix = "/usr"; # /bin is a symlink to /usr/bin on Debian, add a prefix to avoid replacing original `/bin`
  paths = [
    bin # the binary with a `$out/bin/wasmcloud`

    pkgs.dockerTools.caCertificates
  ];
  postBuild = ''
    mv $out/usr/etc $out/etc
  '';
```

This merged the binary in `/usr/bin` with all existing Debian binaries as expected and I was also able to access the CA cert bundle in `/etc`
