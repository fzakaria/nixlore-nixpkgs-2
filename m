From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: update proxyCache option
Date: Sat, 25 Mar 2023 12:14:57 +0000
Message-ID: <222934.c1483809200@nixpkgs.nixlore.dev>
In-Reply-To: <222934@nixpkgs.nixlore.dev>
References: <222934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222934#issuecomment-1483809200
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Hey, don't hesitate to join the NixOS Dev matrix to get instant messaging feedback on such questions.
The problem you are running into is that `concatStringsSep` takes `[string]` (see https://noogle.dev/?selected=%22lib.strings.concatStringsSep%22&term=%22concatStringsSep%22) and you passed `cfg.proxyCache: AttrSet`.

You need to turn the attrset into a list.
For this, an easy way is to do something like:

```
let mkProxyCache = name: proxyCache: proxy_cache_path /var/cache/nginx/${name} keys_zone=${proxyCache.keysZoneName}:${proxyCache.keysZoneSize}
                                          levels=${proxyCache.levels}
                                          use_temp_path=${if proxyCache.useTempPath then "on" else "off"}
                                          inactive=${proxyCache.inactive}
                                          max_size=${proxyCache.maxSize};
in
concatStringsSep "\n" (mapAttrsToList mkProxyCache cfg.proxyCache)
```

Stuff like this should get you where you want to be. :)
