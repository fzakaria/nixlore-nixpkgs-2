From: "arriven" <arriven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint not working with go1.18
Date: Fri, 01 Apr 2022 10:11:55 +0000
Message-ID: <166700.c1085714627@nixpkgs.nixlore.dev>
In-Reply-To: <166700@nixpkgs.nixlore.dev>
References: <166700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166700#issuecomment-1085714627
X-GitHub-Login: arriven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, found how to fix it locally but I'll prepare a PR to bump go version used to build it pretty soon (as soon as I finish cloning nixpkgs)

for those struggling like me you can just import following nix derivation instead of the package (a bit hacky but does the job):
```nix
with import <nixpkgs>{};

buildGo118Module rec {
  pname = "golangci-lint";
  version = "1.45.2";

  src = fetchFromGitHub {
    owner = "golangci";
    repo = "golangci-lint";
    rev = "v${version}";
    sha256 = "sha256-Mr45nJbpyzxo0ZPwx22JW2WrjyjI9FPpl+gZ7NIc6WQ=";
  };

  vendorSha256 = "sha256-pcbKg1ePN8pObS9EzP3QYjtaty27L9sroKUs/qEPtJo=";

  doCheck = false;

  subPackages = [ "cmd/golangci-lint" ];

  nativeBuildInputs = [ installShellFiles ];

  ldflags = [
    "-s" "-w" "-X main.version=${version}" "-X main.commit=v${version}" "-X main.date=19700101-00:00:00"
  ];

  postInstall = ''
    for shell in bash zsh fish; do
      HOME=$TMPDIR $out/bin/golangci-lint completion $shell > golangci-lint.$shell
      installShellCompletion golangci-lint.$shell
    done
  '';

  meta = with lib; {
    description = "Fast linters Runner for Go";
    homepage = "https://golangci-lint.run/";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ anpryl manveru mic92 ];
  };
}
```
