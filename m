From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ruff-lsp: init at 0.0.24
Date: Fri, 21 Apr 2023 08:46:04 +0000
Message-ID: <214720.c1517490035@nixpkgs.nixlore.dev>
In-Reply-To: <214720@nixpkgs.nixlore.dev>
References: <214720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214720#issuecomment-1517490035
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested locally and I don't understand why the test is failing.
The ruff binary is clearly present.
Running
```
ruff --version
python -m ruff_lsp --version
```
in the `preCheck` phase works fine.

However, when running the LSP from the `test_server.py` file to analyze
```python
import sys

print(x)
```
no diagnostic is returned, so the test fails.

It is even weirder if the same test succeeds on your mac.

Note: Running the test manually from the repo works fine.
```
git clone https://github.com/charliermarsh/ruff-lsp.git
cd ruff-lsp
python -m venv venv
source venv/bin/activate
just install
just test
```
