From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Tue, 13 Jun 2023 23:35:37 +0000
Message-ID: <211117.c1590195161@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1590195161
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Arnoud, thanks for the help!

Yes, I am the developer of the installer package. For the directory and file, I can confirm that they are accessible:

```
$ ls -l /nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/
total 4
dr-xr-xr-x 7 nobody nogroup 4096 Jan  1  1970 Mathematica
$ ls -l /nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/FrontEnd/StyleSheets/StylesheetFormatting.nb 
-r--r--r-- 1 nobody nogroup 25686 Jan  1  1970 /nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/FrontEnd/StyleSheets/StylesheetFormatting.nb
```

The user, group, and mtime are modified by Nix during derivation realization and should not affect the accessibility of the files.

Meanwhile, I got the following reply from Wolfram Support:

> This issue has been recently reported on other Linux distributions currently supported by Mathematica. Our developers have found that the fully resolved installation path is changing from one launch to the next, however, they couldn't pinpoint the root cause for this behavior and they are still working on it.

I will forward any updates after that here as well.
