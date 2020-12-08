From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromedriver hash is incorrect
Date: Tue, 08 Dec 2020 13:11:30 +0000
Message-ID: <106272.c740610429@nixpkgs.nixlore.dev>
In-Reply-To: <106272@nixpkgs.nixlore.dev>
References: <106272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106272#issuecomment-740610429
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some links to better document this:
- Initial commit for the update: https://github.com/NixOS/nixpkgs/commit/36d40f77a9e4872f71d22371f36b6a0eb4e57b2f
- New commit to update the hash: https://github.com/NixOS/nixpkgs/commit/d35b635628c417dd1f46f6a9d26e4b3be98c0a1b
- Failing Hydra build(s): https://hydra.nixos.org/build/132208402
- Communication with upstream: https://groups.google.com/g/chromedriver-users/c/kKaMPCkvJVw/m/Mejoy0UFAAAJ

diffoscope output:
```console
$ diffoscope /nix/store/ip7sbkrkj1gqjsfb01f449zvgqm8qrdr-chromedriver_linux64.zip /nix/store/xssshmydphnbbc2hc0r4gmn9ixsf3byx-chromedriver_linux64.zip
--- /nix/store/ip7sbkrkj1gqjsfb01f449zvgqm8qrdr-chromedriver_linux64.zip
+++ /nix/store/xssshmydphnbbc2hc0r4gmn9ixsf3byx-chromedriver_linux64.zip
├── zipinfo {}
│ @@ -1,3 +1,3 @@
│  Zip file size: 6121623 bytes, number of entries: 1
│ --rwxr-xr-x  3.0 unx 12405080 bx defN 20-Dec-02 16:42 chromedriver
│ +-rwxr-xr-x  3.0 unx 12405080 bx defN 20-Dec-03 18:14 chromedriver
│  1 file, 12405080 bytes uncompressed, 6121449 bytes compressed:  50.7%
```
