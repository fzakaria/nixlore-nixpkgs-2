From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_rPackages.stray_0.1.1_=E2=86=92_0.1.3?=
Date: Mon, 17 Apr 2023 10:37:36 +0000
Message-ID: <226619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226619
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: stray
- Latest released version: 0.1.3

- Current version on the unstable channel: 0.1.1
- Current version on the stable/release channel: 0.1.1

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
Unsure maybe @jbedo @Et7f3

Wanted to try stray integration in hybrid-bar but needs 0.1.3 which is not published on https://cran.r-project.org/ but on https://crates.io/crates/stray but as the rPackages build-system is quite complex I wasn't able to archive it on my own in reasonable time. Tried to override sources in r-modules/default.nix under otherOverrides:
```
    stray = old.stray.overrideAttrs (attrs: {
      src = pkgs.fetchzip {
        url = "https://github.com/oknozor/stray/archive/refs/tags/0.1.3.zip";
        sha256 = "sha256-LWlKIxQnVu70GY7e5U2beTjX/XmJd3Dlm0NONH46/F4=";
      };
    });

```
but this fails with:
```
error: builder for '/nix/store/d8xy5kkdpr87w7a6kxslay78wzjgm3v1-r-stray-0.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/hv1qxx8sdzb5sdl7fjx646ssf0arnci6-source
       > source root is source
       > patching sources
       > configuring
       > building
       > running tests
       > installing
       > Warning: invalid package '.'
       > Error: ERROR: no packages specified
       For full logs, run 'nix log /nix/store/d8xy5kkdpr87w7a6kxslay78wzjgm3v1-r-stray-0.1.1.drv'.
```
How can I get cran to publish the update or do a proper override?

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226619
