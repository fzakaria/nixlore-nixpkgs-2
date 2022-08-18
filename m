From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-16
Date: Thu, 18 Aug 2022 11:01:00 +0000
Message-ID: <186941.c1219355705@nixpkgs.nixlore.dev>
In-Reply-To: <186941@nixpkgs.nixlore.dev>
References: <186941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186941#issuecomment-1219355705
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `libreoffice*` builds have issues due to gpgme update.  `configure.ac` detection fails, apparently due to the check mixing C and C++ incorrectly.  ~~But when I force-skip that, I end up with linker errors during build anyway, e.g.:~~
  ```
  docpasswordhelper.cxx:(.text+0x2c74): undefined reference to `GpgME::initializeLibrary()'
  ```
  EDIT: I modified it incorrectly, retrying now.  I'm not good with autotools.
  
  maintainers: @7c6f434c
