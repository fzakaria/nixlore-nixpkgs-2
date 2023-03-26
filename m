From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice no longer works headlessly
Date: Sun, 26 Mar 2023 10:12:18 +0000
Message-ID: <223186.c1484051494@nixpkgs.nixlore.dev>
In-Reply-To: <223186@nixpkgs.nixlore.dev>
References: <223186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223186#issuecomment-1484051494
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error window on `swriter handout.odt`

Aish... didn't realize this usage would break when I added the `--chdir` flag to `makeWrapper`... As a workaround, you can run the unwrapped executables in the meantime, this should work (works for me):

```
$(nix-build libreoffice.unwrapped)/lib/libreoffice/program/swriter --convert-to pdf some.odt
```

I'm a bit confused though, which `nixpkgs` revision are you evaluating exactly? `87807e64a5e` which is used in your `nix-info -m` report is before the wrapper rewrite.
