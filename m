From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to use p11-kit for pkcs#11 modules
Date: Sat, 07 May 2022 18:17:04 +0000
Message-ID: <171978.c1120257121@nixpkgs.nixlore.dev>
In-Reply-To: <171978@nixpkgs.nixlore.dev>
References: <171978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171978#issuecomment-1120257121
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, apparently I read the manpage wrong, and individual module configs need to go into `/etc/pkcs11/modules/$name`, not `/etc/pkcs11/pkcs11.conf`.

With

```
  environment.etc."pkcs11/modules/onepin-opensc-pkcs11".text = ''
    module: ${pkgs.opensc}/lib/onepin-opensc-pkcs11.so
    critical: yes
  '';
```

I get `p11-kit list-modules` to show the module, and `p11tool --list-tokens` to show the token.

However, firefox still doesn't seem to be using p11-kit. Time to debug that…
