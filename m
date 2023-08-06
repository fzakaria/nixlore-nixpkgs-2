From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode/vscodium: Random crashes
Date: Sun, 06 Aug 2023 21:25:12 +0000
Message-ID: <237978.c1666971174@nixpkgs.nixlore.dev>
In-Reply-To: <237978@nixpkgs.nixlore.dev>
References: <237978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237978#issuecomment-1666971174
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@icodeforyou-dot-net's solution didn't solve my issue but showed me a way to improve one for my case and avoid duplicate desktop-files as well:

```
      (self: super: {
        vscodium = super.vscodium.overrideAttrs (_: {
          preFixup = ''
            gappsWrapperArgs+=(
              # Add gio to PATH so that moving files to the trash works when not using a desktop environment
              --prefix PATH : ${super.glib.bin}/bin
            )
          '';
        });
      })
```

You need to check if something breaks on update if preFixup changed as it is overwritten not appended.
