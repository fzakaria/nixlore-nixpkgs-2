From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: charasay
Date: Wed, 24 May 2023 19:39:12 +0000
Message-ID: <233863.c1561828059@nixpkgs.nixlore.dev>
In-Reply-To: <233863@nixpkgs.nixlore.dev>
References: <233863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233863#issuecomment-1561828059
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, rustPlatform
, fetchFromGitHub
, installShellFiles
}:

rustPlatform.buildRustPackage rec {
  pname = "charasay";
  version = "2.0.0";

  src = fetchFromGitHub {
    owner = "latipun7";
    repo = pname;
    rev = "${version}";
    hash = "sha256-99lMXgSHgxKc0GHnRRciMoZ+rQJyMAx+27fj6NkXxds=";
  };

  cargoHash = "sha256-bLzk/IgQniu04VZCaaCETEQxLtesMtJuBBWezYecN0A=";

  nativeBuildInputs = [ installShellFiles ];

  postInstall = ''
    installShellCompletion --cmd himalaya \
      --bash <($out/bin/chara completion --shell bash) \
      --fish <($out/bin/chara completion --shell fish) \
      --zsh <($out/bin/chara completion --shell zsh)
  '';

  meta = with lib; {
    description = "The future of cowsay - Colorful characters saying something";
    homepage = "https://github.com/latipun7/charasay";
    license = licenses.mit;
    maintainers = with maintainers; [ your_name ]; #add yourself to lib/maintainers.nix
  };
}
```
