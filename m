From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Fri, 12 Aug 2022 15:25:41 +0000
Message-ID: <184511.c1213231875@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1213231875
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonahaberle I'll take that beer

`shell.nix`
```nix
with import (builtins.fetchTarball {
  name = "nixpkgs-yrd-playwright";
  url = "https://github.com/yrd/nixpkgs/archive/dc5c9bca2e95424dd391c05515723f2bbf37104e.tar.gz";
  sha256 = "1cz9ba2cp47329rnk6mn6bjy3bq1wpk99qyaw4ilk895sdzny9d0";
}) {};

let
  pytest-base-url = poetry2nix.mkPoetryApplication rec {
    projectDir = fetchFromGitHub {
      owner = "pytest-dev";
      repo = "pytest-base-url";
      rev = "v2.0.0";
      sha256 = "0fbf5hv8ifyg4acdjclwv86gra1clsd10xmcld1vyycd6mx4pamz";
    };
    python = python3;
  };

  # built by poetry, so lots of library conflicts here
  pytest-burl-path = "${pytest-base-url}/${python3.sitePackages}";

  pytest-playwright = with python3Packages; buildPythonPackage rec {
    version = "0.3.0";
    pname = "pytest-playwright";
    disabled = pythonOlder "3.7";

    src = fetchFromGitHub {
      owner = "microsoft";
      repo = "playwright-pytest";
      rev = "v${version}";
      sha256 = "1m2g9gv2h2gj9qnnjsw453fjsqjaydc6mvpg2q14jj01nk2x0z3w";
    };

    postPatch = ''
      substituteInPlace setup.py \
          --replace 'playwright>=1.18' 'playwright' \
          --replace 'setup_requires=["setuptools_scm"],' ""
      # Replace the functionality of setuptools-scm
      echo 'version = "${version}"' > _repo_version.py
      export PYTHONPATH="''${PYTHONPATH}:${pytest-burl-path}"
    '';

    dontUsePythonCatchConflicts = true;

    propagatedBuildInputs = [
      playwright
      pytest
      python-slugify
    ];
  };
in
mkShell {
  name = "playwright";

  packages = [
    (python3.withPackages (pypkgs: with pypkgs; [
      playwright
      pytest-playwright
    ]))
  ];

  shellHook = ''
    export PYTHONPATH="''${PYTHONPATH}:${pytest-burl-path}"
    export PLAYWRIGHT_BROWSERS_PATH=${python3.pkgs.playwright.browsers-linux}
  '';
}
```

`test_my_application.py` (from the Getting Started)
```python
import re
from playwright.sync_api import Page, expect

def test_homepage_has_Playwright_in_title_and_get_started_link_linking_to_the_intro_page(page: Page):
    page.goto("https://playwright.dev/")

    # Expect a title "to contain" a substring.
    expect(page).to_have_title(re.compile("Playwright"))

    # create a locator
    get_started = page.locator("text=Get Started")

    # Expect an attribute "to be strictly equal" to the value.
    expect(get_started).to_have_attribute("href", "/docs/intro")

    # Click the get started link.
    get_started.click()

    # Expects the URL to contain intro.
    expect(page).to_have_url(re.compile(".*intro"))
```

both of these files together in a directory:
```bash
$ nix-shell --run pytest
============================ test session starts =============================
platform linux -- Python 3.9.12, pytest-7.1.1, pluggy-1.0.0
rootdir: /home/michael/playwright
plugins: base-url-2.0.0, playwright-0.0.0
collected 1 item                                                             

test_my_application.py .                                               [100%]

============================== warnings summary ==============================
test_my_application.py: 224 warnings
  DeprecationWarning: pyee.AsyncIOEventEmitter has been moved to the pyee.asyncio module.
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
====================== 1 passed, 224 warnings in 0.89s =======================
```
