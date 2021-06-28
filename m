From: "zoedsoupe" <zoedsoupe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python38Packages.docxtpl checkPhase fails in two tests!
Date: Mon, 28 Jun 2021 15:20:46 +0000
Message-ID: <128518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128518
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The lib "docxtpl" for `python38Packages` failt in the `checkPhase` with two errors.
So I tried to make an overlay to disable `checkPhase`, however, had no success.

Another problem is that my overlay is using the wrong version of `python-docx` to create the derivation (propably my fault)
```sh
builder for '/nix/store/4sgn9ry5xhf1b8s5i7fcqr0bi6n6l662-python3.8-python-docx-0.8.10.drv' failed with exit code 1
```
my relevant overlay:
```nix
{ pkgs, fetchurl }:

with pkgs.python38Packages;

self: super: {
  "python-docx" = super.buildPythonPackage rec {
    pname = "python-docx";
    version = "0.8.11";
    src = fetchPypi {
      inherit pname version;
      sha256 = "bc76ecac6b2d00ce6442a69d03a6f35c71cd72293cd8405a7472dfe317920024";
    };
    doCheck = false;
    checkPhase = "";
    propagatedBuildInputs = [ lxml ];
  };
  "docxtpl" = super.buildPythonPackage rec {
    pname = "docxtpl";
    version = "0.11.1";
    src = fetchPypi {
      inherit pname version;
      sha256 = "1w7ah501mw7zz2rvkmnj32b6pwcna0yijgd0ax1z5g1irs9fm62w";
    };
    format = "wheel";
    doCheck = false;
    propagatedBuildInputs = [
      super."python-docx"
      jinja2
      lxml
      six
    ];
  };
  "flask-debugtoolbar" = super.buildPythonPackage rec {
    pname = "flask-debugtoolbar";
    version = "0.11.0";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/0e/60/c3e8de2191ecf78d750d1038ab45195b97a9ee569351865d60d01941bcc6/Flask_DebugToolbar-0.11.0-py2.py3-none-any.whl";
      sha256 = "1cy5kavcap4k317v5ks8aanba032jycwr0bf6xl3q8wrqpa816hf";
    };
    format = "wheel";
    doCheck = false;
    propagatedBuildInputs = [
      blinker
      flask
      itsdangerous
      werkzeug
    ];
  };
  "flask-moment" = super.buildPythonPackage rec {
    pname = "flask-moment";
    version = "1.0.1";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/3d/de/1389a8c7e5eaf96a4b8ea5abccc262f7eee47ce76aca3a0c1b3527930fad/Flask_Moment-1.0.1-py3-none-any.whl";
      sha256 = "15y4xmp7vzjin7vdx6l7gqhw17wyg02bmfnmwyx5ra1msmk56lgj";
    };
    format = "wheel";
    doCheck = false;
    propagatedBuildInputs = [
      flask
    ];
  };
  "flask-shell-ipython" = super.buildPythonPackage rec {
    pname = "flask-shell-ipython";
    version = "0.4.1";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/10/6b/a45278cbff711cc7b8904bd38679a8cc249c4db825a76ae332302f59d398/flask_shell_ipython-0.4.1-py2.py3-none-any.whl";
      sha256 = "1lwhk080kvzr3ys6wl55zbnic1zx0p6ikiwr4xjxy7l3svxb84pj";
    };
    format = "wheel";
    doCheck = false;
    propagatedBuildInputs = [
      flask
      ipython
      click
    ];
  };
  "flask-weasyprint" = super.buildPythonPackage rec {
    pname = "flask-weasyprint";
    version = "0.6";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/0f/b5/7292f35a199ea50ac82b06d2a9000a51d16282469f674686fcadc2ae00fb/Flask_WeasyPrint-0.6-py2.py3-none-any.whl";
      sha256 = "1brccbjnnanmkq1c6xjnhqi74rnz0d55qagbzqankc718z6j9138";
    };
    format = "wheel";
    doCheck = false;
    propagatedBuildInputs = [
      flask
      weasyprint
    ];
  };
  "jinja2-webpack" = super.buildPythonPackage rec {
    pname = "jinja2-webpack";
    version = "0.2.0";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/bd/e3/adae7bc99a68f5b0cc9c89a1681e073bc1b29d78ac98b964691720f0989a/jinja2_webpack-0.2.0-py2.py3-none-any.whl";
      sha256 = "0dvz4lwk7nlxghbivas9fjbbggiav3mw83lxr0j6cfnsxvln3kzr";
    };
    format = "wheel";
    doCheck = false;
    propagatedBuildInputs = [
      jinja2
    ];
  };
  "sqlalchemy-mixins" = super.buildPythonPackage rec {
    pname = "sqlalchemy-mixins";
    version = "1.4";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/c8/28/2d018a09097c30746461f50da4a2ff3346a1ed6a5bac7bc12583124ddbda/sqlalchemy_mixins-1.4-py3-none-any.whl";
      sha256 = "0rbzfr0m2b28miyc3ii70wma999wh949sxdv0m90r6hgrk36rxfj";
    };
    format = "wheel";
    doCheck = false;
    propagatedBuildInputs = [
      sqlalchemy
      six
    ];
  };
  "validate-docbr" = super.buildPythonPackage rec {
    pname = "validate-docbr";
    version = "1.8.2";
    src = fetchurl {
      url = "https://files.pythonhosted.org/packages/a6/ff/f68743b87156a375d33e278f081d6ab95793dda9bfae5f0fb4e376d426e5/validate_docbr-1.8.2-py3-none-any.whl";
      sha256 = "1ym5m2fxjsfw5qkcrq28dyv50bg8yib6q4mqdz0xpqwpxjw8g0i0";
    };
    format = "wheel";
    doCheck = false;
  };
}
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p python38Packages.docxtpl`

**Expected behavior**
`checkPhase` would to pass successfully once the latest release of this lib in github is passsing in the build system.
At least my overlay needs to work while lib's maintainers solve the `checkPhase`.

**Screenshots**
![image](https://user-images.githubusercontent.com/44469426/123661622-1300ee00-d80b-11eb-927f-4f73823390f9.png)

![image](https://user-images.githubusercontent.com/44469426/123661578-0a101c80-d80b-11eb-926f-0d2fea659cdb.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.12.10, NixOS, 21.11pre295280.fa0326ce523 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixos-21.11pre296557.33d42ad7cf2"`
 - channels(matthew): `"home-manager, nixos-21.11pre296557.33d42ad7cf2, nixpkgs-21.11pre295944.0747387223e"`
 - nixpkgs: `/home/matthew/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - python28Packages.python-docx
  - python38Packages.docxtpl
# a list of nixos modules affected by the problem
module:
  - python28Packages.python-docx
  - python38Packages.docxtpl
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128518
