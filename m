From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: seexpr: build failure after "sip: 4.19.22 -> 4.19.24" upgrade
Date: Sun, 26 Sep 2021 16:14:40 +0000
Message-ID: <139548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139548
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A year ago `sip was updated in 98e6fdd6a6aa88fa65ca675cf09106e6d9a1045d "python3.pkgs.sip: 4.19.22 -> 4.19.24" which broke seexpr: https://hydra.nixos.org/build/154275497

```
./sipexpreditorpart0.cpp: In function 'void* array_SeExprEdDialog(Py_ssize_t)':
./sipexpreditorpart0.cpp:29803:43: error: no matching function for call to 'SeExprEdDialog::SeExprEdDialog()'
29803 |     return new  ::SeExprEdDialog[sipNrElem];
      |                                           ^
```

It looks like `sip` assumes that `SeExprEdDialog` and friends are expected to have default constructor. Manybe there is an annotation we could use to disable it? Or just remove the package given it's broken for a year?

### Notify maintainers

Cc @Hodapp87 @doronbehar 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: seexpr
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139548
