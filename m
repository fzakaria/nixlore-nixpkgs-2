From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: termpdf.py outdated
Date: Fri, 16 Dec 2022 14:20:35 +0000
Message-ID: <206409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206409
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since 22.11 `termpdf.py` fails with
```
Traceback (most recent call last):
  File "/nix/store/1hm69dy28axc77z7jzcg8mscq8885sdp-termpdf.py-2019-10-03/bin/.termpdf.
py-wrapped", line 1743, in main
    doc = Document(path)
  File "/nix/store/1hm69dy28axc77z7jzcg8mscq8885sdp-termpdf.py-2019-10-03/bin/.termpdf.
py-wrapped", line 269, in __init__
    self.layout(rect=fitz.PaperRect('A6'),fontsize=fontsize)
AttributeError: module 'fitz' has no attribute 'PaperRect'. Did you mean: 'paper_rect'?

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/1hm69dy28axc77z7jzcg8mscq8885sdp-termpdf.py-2019-10-03/bin/.termpdf.
py-wrapped", line 1778, in <module>
    main()
  File "/nix/store/1hm69dy28axc77z7jzcg8mscq8885sdp-termpdf.py-2019-10-03/bin/.termpdf.
py-wrapped", line 1745, in main
    raise SystemExit('Unable to open ' + files[0])
NameError: name 'files' is not defined. Did you mean: 'filter'?
```
### Steps To Reproduce
Run `termpdf.py my.pdf`

### Expected behavior
termpdf.py should display pdfs in kitty terminal

### Additional context
fitz attributes have been fixed upstream, but the nixpkgs version (2019-10-03) is outdated. The following overlay fetches the latest version (2022-03-28) and solves the problem:
```
 nixpkgs.overlays = [
    (self: super: {
      termpdfpy = super.termpdfpy.overrideAttrs (old: {
        version = "2022-03-28";
        src = super.fetchFromGitHub {
          owner = "dsanson";
          repo = "termpdf.py";
          rev = "e7bd0824cb7d340b8dba7d862e696dba9cb5e5e2";
          sha256 = "HLQZBaDoZFVBs4JfJcwhrLx8pxdEI56/iTpUjT5pBhk=";
        };
      });
    }

    )
  ];
```
### Notify maintainers

@teto

---
GitHub: https://github.com/NixOS/nixpkgs/issues/206409
