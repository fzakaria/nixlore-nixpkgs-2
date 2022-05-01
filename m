From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: 7.82.0 -> 7.83.0
Date: Sun, 01 May 2022 07:00:33 +0000
Message-ID: <170654.c1114151193@nixpkgs.nixlore.dev>
In-Reply-To: <170654@nixpkgs.nixlore.dev>
References: <170654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170654#issuecomment-1114151193
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims 85f5539c4bed08e58c1ea4d00fdc903e9abb2951 `curl: 7.82.0 -> 7.83.0` broke `python3Packages.pycurl` tests in `staging` (curl error messages added (or removed?) `!`):

```
$ nix build -f. -L python3Packages.pycurl
...
python3.9-pycurl> tests/error_test.py F..F                                                 [ 12%]
...
python3.9-pycurl> >           self.assertEqual('No URL set!', msg)
python3.9-pycurl> E           AssertionError: 'No URL set!' != 'No URL set'
python3.9-pycurl> E           - No URL set!
python3.9-pycurl> E           ?           -
python3.9-pycurl> E           + No URL set
python3.9-pycurl> tests/error_test.py:32: AssertionError
```
