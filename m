From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conserver: init at 8.2.7
Date: Fri, 15 Jul 2022 01:23:48 +0000
Message-ID: <181543.r1039686214@nixpkgs.nixlore.dev>
In-Reply-To: <181543@nixpkgs.nixlore.dev>
References: <181543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181543#pullrequestreview-1039686214
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Fails on a mac:

```
clang -O -I.. -I.. -I. -DHAVE_CONFIG_H -DSYSCONFDIR=\"/nix/store/2ispqg4qla6vm4g9ys9pbqc7vxz08vkh-conserver-8.2.7/etc\"   -c -o group.o group.c
group.c:5041:9: error: expected identifier or '('
    int true = 1;
        ^
/nix/store/w9nvf63qn54vba3apqdkc4ss5wffaq8q-clang-wrapper-11.1.0/resource-root/include/stdbool.h:16:14: note: expanded from macro 'true'
#define true 1
             ^
group.c:5200:42: error: cannot take the address of an rvalue of type 'int'
        (sfd, SOL_SOCKET, SO_REUSEADDR, (char *)&true, sizeof(true))
                                                ^~~~~
2 errors generated.
```

Should be easy to patch, I'll test it and send something soon.

But also noticed in the build logs:
```
                      Feature Summary

  Unix domain sockets (--with-uds)       : NO
         TCP wrappers (--with-libwrap)   : NO
              OpenSSL (--with-openssl)   : NO
              GSS-API (--with-gssapi)    : NO
             FreeIPMI (--with-freeipmi)  : NO
              dmalloc (--with-dmalloc)   : NO
          PAM support (--with-pam)       : NO
         IPv6 support (--with-ipv6)      : NO
```
It looks like it would be good to support at least a few of those by default (uds, ssl, ipv6), with maybe options for the other ones?
