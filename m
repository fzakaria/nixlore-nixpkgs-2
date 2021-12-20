From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build pyradio with `requests` and `dnspython`
Date: Mon, 20 Dec 2021 15:44:18 +0000
Message-ID: <151428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151428
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: pyradio

current version: 0.8.9
desired version: 0.8.9 built with `requests'; see [readme](https://github.com/coderholic/pyradio#packaging-pyradio)

###### Notify maintainers

maintainers: @contrun

###### Note for maintainers

Please tag this issue in your PR.

----

I tried my hand on building this myself, but maybe someone experienced can take a look?
```nix
with import <nixpkgs> {};
#{ lib, python3Packages, fetchFromGitHub }:

python3Packages.buildPythonApplication rec {
  pname = "pyradio";
  version = "0.8.9.9";

  src = fetchFromGitHub {
    owner = "coderholic";
    repo = pname;
    rev = version;
    sha256 = "04asw5alkkf2q5iixswarj6ddb0y4a6ixm7cckl6204jiyxpv6kc";
  };

  propagatedBuildInputs = with python39Packages; [
    dnspython
    requests
  ];

  prePatch = ''
	  sed -i 's/distro = None/distro = NixOS/' pyradio/config
	  ''; 

  checkPhase = ''
    $out/bin/pyradio --help
  '';

  meta = with lib; {
    homepage = "http://www.coderholic.com/pyradio/";
    description = "Curses based internet radio player";
    license = licenses.mit;
    maintainers = with maintainers; [ contrun ];
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151428
