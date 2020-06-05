From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: leo-editor missing run time dependency
Date: Fri, 05 Jun 2020 11:05:12 +0000
Message-ID: <89534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89534
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you run leo it will give you a warning about missing the meta package. I don't use leo and only tested it in home-manager but a preamble like this should work:

```

let

Meta = buildPythonPackage rec {
  pname = "Meta";
  version = "1.0.2";

  src = fetchPypi {
    pname = "meta";
    inherit version;
    sha256 = "0xh69dkvy5x5f9h2qig5i57f45hf78zaqk7g6r4f029c457x5frm";
  };

  # TODO tests
  # buildInputs = with python3.pkgs; [ networkx ];
  checkPhase = "true";

  meta = {
    description = "Pure Python module containing a framework to manipulate and analyze python abstract syntax trees and bytecode";
    homepage = http://srossross.github.io/Meta/;
    license = lib.licenses.bsd;
  };
};

in
```

...and then propagate it into propagatedBuildInputs.

@r-ryantm @leonardoce

p.s.

screenshot: https://gist.github.com/RamKromberg/262f6ab4ac54e504d697c4235f9b65e9

it's on the bottom left textbox stating:

```
livecode.py: can not import meta
you can install meta with 'pip install meta'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89534
