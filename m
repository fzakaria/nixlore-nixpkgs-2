From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hebrew spell checker by default
Date: Mon, 28 Feb 2022 13:17:53 +0000
Message-ID: <152981.c1054248054@nixpkgs.nixlore.dev>
In-Reply-To: <152981@nixpkgs.nixlore.dev>
References: <152981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152981#issuecomment-1054248054
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arch links enchant against hspell too. The difference is that they rely on `libhspell.so.0` being found in `/usr/lib`. When user does not install the optional dependency, the dynamic linker will not be able to find it so [`dlopen` call will fail](https://github.com/AbiWord/enchant/blob/49d87fea52bb19770f76710cfaf69881246a7219/src/lib.c#L843), making enchant skip the provider. On Nix, we do not have `/usr/lib` so we rely `DT_RUNPATH` entry in the ELF file. And since the `DT_RUNPATH` contains absolute paths to directories containing libraries listed in `DT_NEEDED` entries, Nix will include the packages into the closure.
