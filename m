From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: init at 0.1.3
Date: Sat, 11 Jul 2020 22:06:37 +0000
Message-ID: <92965.c657137163@nixpkgs.nixlore.dev>
In-Reply-To: <92965@nixpkgs.nixlore.dev>
References: <92965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92965#issuecomment-657137163
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems https://github.com/go-piv/piv-go doesn't properly use pkgconfig to ask for the include path, but instead hardcodes CFLAGS. They even have a TODO in their code:

https://github.com/go-piv/piv-go/blob/master/piv/pcsc_unix.go#L21-L31

If we discover things with pkgconfig, the right paths are discovered:

```
[nix-shell:~/dev/nixos/nixpkgs]$ exit
❯ nix-shell -p pcsclite -p pkgconfig
[nix-shell:~/dev/nixos/nixpkgs]$ pkg-config --cflags libpcsclite
-pthread -I/nix/store/yyr6mi1l5n4wj7lpd9xvbmnd6zfnpqrk-pcsclite-1.8.26-dev/include/PCSC
```
