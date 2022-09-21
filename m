From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: remove leaked reference to pipewire.dev output
Date: Wed, 21 Sep 2022 21:05:40 +0000
Message-ID: <192165.r1116093140@nixpkgs.nixlore.dev>
In-Reply-To: <192165@nixpkgs.nixlore.dev>
References: <192165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192165#pullrequestreview-1116093140
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hah, interesting. Looks like the references will appear in every user of `spa/include/spa/pod/iter.h` as the references will get embedded by `spa_return_val_if_fail()` macro:

```c
#define spa_return_val_if_fail(expr, val)                               \
        do {                                                            \
                if (SPA_UNLIKELY(!(expr))) {                            \
                        fprintf(stderr, "'%s' failed at %s:%u %s()\n",  \
                                #expr , __FILE__, __LINE__, __func__);  \
                        return (val);                                   \
                }                                                       \
        } while(false)
```

`__FILE__` gets expanded to a thing like `/nix/store/il807dk6pxchjnajfngkv40nysssgwvb-pipewire-0.3.56-dev/include/spa-0.2/spa/pod/iter.h`. `removeReferencesTo` sounds like a reasonable workaround.

Reviewed-by: trofi <trofi@users.noreply.github.com>
