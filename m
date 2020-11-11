From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JVM default library path includes system folders
Date: Wed, 11 Nov 2020 21:20:45 +0000
Message-ID: <103493.c725667716@nixpkgs.nixlore.dev>
In-Reply-To: <103493@nixpkgs.nixlore.dev>
References: <103493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103493#issuecomment-725667716
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest the OVERRIDE_LIBPATH is either set to empty string maybe or even the contents of the ELF RUNPATH header itself.

OVERRIDE_LIBPATH is not sufficient, because it still [hardcodes](https://github.com/openjdk/jdk/blob/50357d136a775872999055bef61057b884d80693/src/hotspot/os/linux/os_linux.cpp#L486) SYS_EXT_DIR/lib, which is somewhere in `/usr`.
We'll need a patch. This also means we might as well write C code to get the right rpath value, even when [re-set](https://github.com/raboof/nixpkgs/blob/d4efa08b536d7dc500c2df45d7efa8087ca19557/pkgs/development/compilers/openjdk/jre.nix#L17).
Although less useful, I'd be ok with a patch that just makes it `""`. At least that will give a somewhat useful error message instead of a crash.

~It seems like OVERRIDE_LIBPATH was designed for cases like ours. Setting it to a static rpath value is tricky because that way we're duplicating it in a way that can't be [re-set](https://github.com/raboof/nixpkgs/blob/d4efa08b536d7dc500c2df45d7efa8087ca19557/pkgs/development/compilers/openjdk/jre.nix#L17) later. It [must be](https://github.com/openjdk/jdk/blob/50357d136a775872999055bef61057b884d80693/src/hotspot/os/linux/os_linux.cpp#L484) a statically known value. So I'd go with the empty value.~
