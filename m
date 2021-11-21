From: "Marco-Sulla" <Marco-Sulla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.frozendict` is failing its tests on darwin
Date: Sun, 21 Nov 2021 23:33:24 +0000
Message-ID: <146765.c974920111@nixpkgs.nixlore.dev>
In-Reply-To: <146765@nixpkgs.nixlore.dev>
References: <146765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146765#issuecomment-974920111
X-GitHub-Login: Marco-Sulla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, there are a lot of errors because I test every protocol of pickle. Currently the latest protocol is the number 5, so there are 6 pickle tests (it exists also the protocol zero), 6 tests for `frozendict` and 6 tests for a subclass of `frozendict`. The other 3 errors are trivial and can be ignored.

Can you do this test? You should open a terminal and do these commands:

git clone https://github.com/Marco-Sulla/python-frozendict.git
cd python-frozendict
python3 -m venv venv
. venv/bin/activate
pip install -U pip setuptools wheel pytest
./setup.py bdist_wheel
pip install --force frozendict-2.1.0*
cd test
pytest
