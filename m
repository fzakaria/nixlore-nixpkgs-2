From: "ashgillman" <ashgillman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix NSS name service (libnss_8.so) is incompatible with Debian/Ubuntu
Date: Mon, 08 May 2023 23:40:08 +0000
Message-ID: <229486.c1539195930@nixpkgs.nixlore.dev>
In-Reply-To: <229486@nixpkgs.nixlore.dev>
References: <229486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229486#issuecomment-1539195930
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes sorry, I'm not sure exactly what the information is so I redacted it.
But the bytes in both the handshake and the response are the same.
First getent passes "passwd", then my username, and the response is empty (so there was no need to redact)
```
09:30:07.435 >>> process getent [560725 -> 851] len 19(19)
0000  02 00 00 00 0b 00 00 00  07 00 00 00 70 61 73 73  ............pass
0010  77 64 00                                          wd.
09:30:07.435 >>> process getent [560725 -> 851] len 19(19)
<username>
0000  02 00 00 00 00 00 00 00  07 00 00 00 <username>  ............<username>
0010  <username>                                          <username>.
09:30:07.435 >>> process nscd [851 -> 560725] len 36(36)
0000  02 00 00 00 ff ff ff ff  00 00 00 00 00 00 00 00  ................
0010  ff ff ff ff ff ff ff ff  00 00 00 00 00 00 00 00  ................
0020  00 00 00 00                                       ....
```
Potentially relevant indirectly, I also get DNS requests with a blank response:
```
09:34:43.337 >>> process DNS Res~er #722 [1579026 -> 851] len 42(42)
0000  02 00 00 00 0e 00 00 00  1e 00 00 00 61 64 64 6f  ............addo
0010  6e 73 2d 70 61 2e 63 6c  69 65 6e 74 73 36 2e 67  ns-pa.clients6.g
0020  6f 6f 67 6c 65 2e 63 6f  6d 00                    oogle.com.
09:34:43.337 >>> process nscd [851 -> 1579026] len 32(32)
0000  02 00 00 00 ff ff ff ff  00 00 00 00 00 00 00 00  ................
0010  ff ff ff ff ff ff ff ff  00 00 00 00 ff ff ff ff  ................
```
I have no understanding of `nscd`, is the last line to response to a request that the original process would receive? I guess this would be consistent with the `nscd` daemon not running correctly and always giving a blank response (so a host error, not a Nix problem)?
