From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlint
Date: Tue, 15 Jun 2021 07:05:05 +0000
Message-ID: <126806.c861237740@nixpkgs.nixlore.dev>
In-Reply-To: <126806@nixpkgs.nixlore.dev>
References: <126806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126806#issuecomment-861237740
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ lib
, buildPythonPackage
, fetchFromGitHub
, gitMinimal
, arrow
, click
, sh
, wheel
}:

buildPythonPackage rec {
  pname = "gitlint";
  version = "0.15.1";

  src = fetchFromGitHub {
    owner = "jorisroovers";
    repo = "gitlint";
    rev = "v${version}";
    sha256 = "sha256-CqmE4V+svSuQAsoX0I3NpUqPU5CQf3fyCHJPrjUjHF4=";
  };

  nativeBuildInputs = [ wheel ];

  propagatedBuildInputs = [
    arrow
    click
    sh
  ];

  preCheck = ''
    export PATH="$out/bin:$PATH"
  '';

  checkInputs = [
    gitMinimal
  ];

  meta = {
    description = "Linting for your git commit messages";
    homepage = "http://jorisroovers.github.io/gitlint";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ kirinnee ];
  };
}
```
