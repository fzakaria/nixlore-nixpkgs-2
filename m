From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firebird: 2.5.7 -> 2.5.9, init 3.0.7, init 4.0.0-rc1
Date: Sat, 15 May 2021 22:09:43 +0000
Message-ID: <121546.rc633011457@nixpkgs.nixlore.dev>
In-Reply-To: <121546.rc633009379@nixpkgs.nixlore.dev>
References: <121546@nixpkgs.nixlore.dev> <121546.rc633009379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121546#discussion_r633011457
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
> @@ -1,91 +1,84 @@
> [...]
>  
> -  # TODO: Probably this hase to be tidied up..
> -  # make install requires beeing. disabling the root checks
> -  # dosen't work. Copying the files manually which can be found
> -  # in ubuntu -dev -classic, -example packages:
> -  # maybe some of those files can be removed again
> -  installPhase = "cp -r gen/firebird $out";
> +    configureFlags = base.configureFlags ++ [ "--with-system-icu" ];

For building FB2.5, I have set:
- icu = null
- configureFlags = [ ]; # NO --with-system-icu, --with-system-editline.

Errors as:
```
IndicClassTables.cpp:229:117: error: narrowing conversion of '2147483651' from 'unsigned int' to 'icu_3_0::IndicClassTable::ScriptFlags' {aka 'int'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wnarrowing^G-Wnarrowing8;;^G]
  229 | static const IndicClassTable teluClassTable = {0x0C00, 0x0C6F, 3, TELU_SCRIPT_FLAGS, teluCharClasses, teluSplitTable};
```
Considering @MarcWeber comment on Firebird 2.5 ideally being built with embedded ICU (version 3.0). So far I could only successfully build it using system ICU.
