From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: charasay
Date: Wed, 24 May 2023 19:07:38 +0000
Message-ID: <233863.c1561789983@nixpkgs.nixlore.dev>
In-Reply-To: <233863@nixpkgs.nixlore.dev>
References: <233863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233863#issuecomment-1561789983
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get something working:

Not sure if I should PR this:
```nix
{ lib, fetchFromGitHub, rustPlatform, installShellFiles, ... }:

rustPlatform.buildRustPackage rec {
  pname = "charasay";
  version = "v2.0.0";

  src = fetchFromGitHub {
    owner = "latipun7";
    repo = pname;
    rev = version;
    hash = "sha256-99lMXgSHgxKc0GHnRRciMoZ+rQJyMAx+27fj6NkXxds=";
  };

  cargoHash = "sha256-bLzk/IgQniu04VZCaaCETEQxLtesMtJuBBWezYecN0A=";

  meta = with lib; {
    description = "The future of cowsay! Colorful characters saying something.";
    homepage = "https://github.com/latipun7/charasay";
    license = licenses.mit;
    maintainers = [ "latipun7" ];
  };

  nativeBuildInputs = [ installShellFiles ];

  postInstall = ''
    installShellCompletion --cmd himalaya \
      --bash <($out/bin/chara completion --shell bash) \
      --fish <($out/bin/chara completion --shell fish) \
      --zsh <($out/bin/chara completion --shell zsh)
  '';
}
```
Inspired by: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=charasay
