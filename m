From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages: regenerate with node2nix 1.9.0
Date: Sun, 24 Jan 2021 17:36:06 +0000
Message-ID: <110545.c766399908@nixpkgs.nixlore.dev>
In-Reply-To: <110545@nixpkgs.nixlore.dev>
References: <110545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110545#issuecomment-766399908
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried to build `spacegun` on **macos** machine I have laying around and node-gyp fails to build there:
```
../../nan/nan_typedarray_contents.h:34:43: warning: 'GetContents' is deprecated: Use GetBackingStore. See http://crbug.com/v8/9908. [-Wdeprecated-declarations]
      data   = static_cast<char*>(buffer->GetContents().Data()) + byte_offset;
                                          ^
/nix/store/9ydhbjglc5ixy1vw7igvp1hg1jph431j-node-sources/deps/v8/include/v8.h:5272:3: note: 'GetContents' has been explicitly marked deprecated here
  V8_DEPRECATE_SOON("Use GetBackingStore. See http://crbug.com/v8/9908.")
  ^
/nix/store/9ydhbjglc5ixy1vw7igvp1hg1jph431j-node-sources/deps/v8/include/v8config.h:402:39: note: expanded from macro 'V8_DEPRECATE_SOON'
# define V8_DEPRECATE_SOON(message) [[deprecated(message)]]
                                      ^
../fsevents.cc:10:10: fatal error: 'CoreServices/CoreServices.h' file not found
#include "CoreServices/CoreServices.h"
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
Not sure if this suppose to be supported or not, I'm not using macos normally myself. I tried and **it fails in master as well**. I think it should be fixable by inclusion of CoreServices but I would rather consider fixing it in separate PR. spaceship also seems to have ungodly number of dependencies :sweat_smile:
