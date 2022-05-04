From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.nbclient` does not work: `import nbclient` fails
Date: Wed, 04 May 2022 18:56:08 +0000
Message-ID: <171493.c1117693755@nixpkgs.nixlore.dev>
In-Reply-To: <171493@nixpkgs.nixlore.dev>
References: <171493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171493#issuecomment-1117693755
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried other `fetchPypi` and `fetchFromGitHub` but neither seems to work. The pypi tarall does contain the source and everything, it's just not getting copied into the output for some reason.
```
❯ tree ~/Downloads/nbclient-0.6.2
/Users/samuelainsworth/Downloads/nbclient-0.6.2
├── CHANGELOG.md
├── CONTRIBUTING.md
├── LICENSE
├── MANIFEST.in
├── PKG-INFO
├── README.md
├── RELEASING.md
├── docs
│   ├── Makefile
│   ├── UPDATE.md
│   ├── _static
│   │   └── custom.css
│   ├── autogen_config.py
│   ├── client.rst
│   ├── conf.py
│   ├── index.rst
│   ├── installation.rst
│   ├── make.bat
│   ├── reference
│   │   ├── index.rst
│   │   ├── modules.rst
│   │   ├── nbclient.rst
│   │   └── nbclient.tests.rst
│   └── requirements-doc.txt
├── nbclient
│   ├── __init__.py
│   ├── _version.py
│   ├── cli.py
│   ├── client.py
│   ├── exceptions.py
│   ├── jsonutil.py
│   ├── output_widget.py
│   ├── py.typed
│   ├── tests
│   │   ├── __init__.py
│   │   ├── base.py
│   │   ├── conftest.py
│   │   ├── fake_kernelmanager.py
│   │   ├── files
│   │   │   ├── Autokill.ipynb
│   │   │   ├── Check\ History\ in\ Memory.ipynb
│   │   │   ├── Clear\ Output.ipynb
│   │   │   ├── Disable\ Stdin.ipynb
│   │   │   ├── Empty\ Cell.ipynb
│   │   │   ├── Error.ipynb
│   │   │   ├── Factorials.ipynb
│   │   │   ├── HelloWorld.ipynb
│   │   │   ├── Inline\ Image.ipynb
│   │   │   ├── Interrupt.ipynb
│   │   │   ├── JupyterWidgets.ipynb
│   │   │   ├── Other\ Comms.ipynb
│   │   │   ├── Output.ipynb
│   │   │   ├── Parallel\ Execute\ A.ipynb
│   │   │   ├── Parallel\ Execute\ B.ipynb
│   │   │   ├── SVG.ipynb
│   │   │   ├── Skip\ Exceptions\ with\ Cell\ Tags.ipynb
│   │   │   ├── Skip\ Exceptions.ipynb
│   │   │   ├── Skip\ Execution\ with\ Cell\ Tag.ipynb
│   │   │   ├── Sleep1s.ipynb
│   │   │   ├── Unicode.ipynb
│   │   │   ├── UnicodePy3.ipynb
│   │   │   ├── python.png
│   │   │   └── update-display-id.ipynb
│   │   ├── test_client.py
│   │   └── test_util.py
│   └── util.py
├── nbclient.egg-info
│   ├── PKG-INFO
│   ├── SOURCES.txt
│   ├── dependency_links.txt
│   ├── entry_points.txt
│   ├── requires.txt
│   └── top_level.txt
├── pyproject.toml
├── requirements-dev.txt
├── requirements.txt
├── setup.cfg
└── setup.py

7 directories, 71 files
```

Why would these contents not be copied into the output?
