From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualfish (pypi)
Date: Sat, 02 Aug 2025 17:12:03 +0000
Message-ID: <207726.c3146623933@nixpkgs.nixlore.dev>
In-Reply-To: <207726@nixpkgs.nixlore.dev>
References: <207726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207726#issuecomment-3146623933
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I started to write this, but it doesn't work because the Python interpreter needed for the fish scripts requires Python dependencies. This means that the executable script produced by the Nix build must have a `PATH` environment variable pointing to a Python interpreter with access to these dependencies. I tried to modify the wrapper's behavior and use the `withPackages` function, but without success.

I've started writing this,  if anyone wants to take the following block of code as a base.

```nix
{
  lib,
  python3Packages,
  fetchFromGitHub,
  pkg-config,
  which,
  fish,
}:

python3Packages.buildPythonApplication rec {
  pname = "virtualfish";
  version = "2.5.9";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "justinmayer";
    repo = "virtualfish";
    tag = version;
    hash = "sha256-xIQ3jLOVIA3qtmRlKC9+UcsNXVJ9FesHNlFJBkqRnmo=";
  };

  build-system = with python3Packages; [ poetry-core ];

  dependencies = with python3Packages; [
    pkgconfig
    psutil
    virtualenv
    packaging
  ];

  makeWrapperArgs = [
    "--prefix PATH : ${
      lib.makeBinPath [
        pkg-config
      ]
    }"
  ];

  nativeCheckInputs = [
    which
    fish
  ]
  ++ (with python3Packages; [
    pytestCheckHook
  ]);

  doCheck = true;

  meta = {
    description = "";
    homepage = "";
    changelog = "";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ theobori ];
    mainProgram = "vf";
  };
}
```
