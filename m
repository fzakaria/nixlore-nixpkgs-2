From: "arnoudbuzing" <arnoudbuzing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Tue, 13 Jun 2023 15:50:42 +0000
Message-ID: <211117.c1589585391@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1589585391
X-GitHub-Login: arnoudbuzing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herberteuler -- Are you the developer of this installer package?

I work for Wolfram and can try to help, but I am 100% unfamiliar with NixOS.

Perhaps as a first question, can you confirm that this directory exists on  a system that shows that startup problem?

```
/nix/store/4s185wg02szp1wc69ax3nlls7qr47ly0-mathematica-13.2.0/libexec/Mathematica
```

Assuming it exists, can you check the file permissions (obviously the user who starts the process should have read and execute permissions on the files in the Mathematica product layout). Please show me that this is the case, for example for the file with the 'permission denied' warning given by strace:

```
53319:[pid   221] openat(AT_FDCWD, "/nix/store/cmwmvjya6crz4b4f8mz43sq2l2icv6cs-mathematica-unpacked-13.2.1/libexec/Mathematica/SystemFiles/FrontEnd/StyleSheets/StylesheetFormatting.nb", O_RDWR) = -1 EACCES (Permission denied)

```
