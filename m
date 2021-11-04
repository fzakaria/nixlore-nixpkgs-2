From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: use libiconv on Darwin
Date: Thu, 04 Nov 2021 07:58:50 +0000
Message-ID: <137870.c960530192@nixpkgs.nixlore.dev>
In-Reply-To: <137870@nixpkgs.nixlore.dev>
References: <137870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137870#issuecomment-960530192
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm wrong, I think this update breaks asciidoctor on darwin.
asciidoctor relies on nokogiri that itself relies on libxml2.
Upon compilation of nokogiri, the following errors occurs
```
In file included from /nix/store/1vpjj9aza91r164sfmcyjjnjfnczlps5-libxml2-2.9.12-dev/include/libxml2/libxm
l/parser.h:812:
/nix/store/1vpjj9aza91r164sfmcyjjnjfnczlps5-libxml2-2.9.12-dev/include/libxml2/libxml/encoding.h:28:10: fa
tal error: 'iconv.h' file not found
#include <iconv.h>
```
Nokogiri itself is including libiconv, however the flag passed to the compilation for nokogiri is not being taken in account when looking for the header in the libxml2 file.
Here is where nokogiri itself requires iconv https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix#L440

It took me a while to find the fix, so I'm just documenting here in case something similar happens to another dependent of libxml2
Basically you have to add a flag to tell it where to look for additional header.
See https://github.com/NixOS/nixpkgs/pull/144582
