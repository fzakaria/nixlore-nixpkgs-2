From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Updates 2022-09-15
Date: Tue, 20 Sep 2022 07:14:38 +0000
Message-ID: <191333.c1251937657@nixpkgs.nixlore.dev>
In-Reply-To: <191333@nixpkgs.nixlore.dev>
References: <191333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191333#issuecomment-1251937657
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not verify the bisection, but suspect that 246216e599eefe157169d2deaec801206fd735d8 `python3Packages.afdko: 3.9.0 -> 3.9.1` broken the build in `staging` and `staging-next` of `python3Packages.afdko`:

```
$ nix build --no-link -f. python310Packages.afdko -L
...
python3.10-afdko> applying patch /nix/store/00r3wz6naq0nmrg7jnf2bgsppkf1ia6f-use-dynamic-system-antlr4-runtime.patch
python3.10-afdko> patching file CMakeLists.txt
python3.10-afdko> Hunk #1 succeeded at 36 with fuzz 2.
python3.10-afdko> patching file c/makeotf/lib/cffread/CMakeLists.txt
python3.10-afdko> patching file c/makeotf/lib/hotconv/CMakeLists.txt
python3.10-afdko> Hunk #1 succeeded at 69 with fuzz 2.
python3.10-afdko> applying patch /nix/store/sickncxw0s730j6gfrnlsi5ndgysi6la-libxml2-cmake-find-package.patch
python3.10-afdko> patching file CMakeLists.txt
python3.10-afdko> Hunk #1 FAILED at 42.
python3.10-afdko> 1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej
```
