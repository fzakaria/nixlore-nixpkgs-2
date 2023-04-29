From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx: add meta section to modules
Date: Sat, 29 Apr 2023 20:17:27 +0000
Message-ID: <208161.c1528864494@nixpkgs.nixlore.dev>
In-Reply-To: <208161@nixpkgs.nixlore.dev>
References: <208161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208161#issuecomment-1528864494
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we loading resty core? I don't think the behavior of the test changed in this PR, so that must have been already broken.
```
machine # [   48.210995] nginx[1089]: nginx: [alert] detected a LuaJIT version which is not OpenResty's; many optimizations will be disabled and performance will be compromised (see https://github.com/openresty/luajit2 for OpenResty's LuaJIT or, even better, consider using the OpenResty releases from https://openresty.org/en/download.html)
machine # [   48.214071] nginx[1089]: nginx: [alert] failed to load the 'resty.core' module (https://github.com/openresty/lua-resty-core); ensure you are using an OpenResty release from https://openresty.org/en/download.html (reason: module 'resty.core' not found:
machine # [   48.217150] nginx[1089]:   no field package.preload['resty.core']
machine # [   48.217819] nginx[1089]:   no file './share/lua/5.1/resty/core.lua'
machine # [   48.218621] nginx[1089]:   no file './resty/core.lua'
machine # [   48.219422] nginx[1089]:   no file './resty/core/init.lua'
machine # [   48.220167] nginx[1089]:   no file './lib/lua/5.1/resty/core.so'
machine # [   48.221001] nginx[1089]:   no file './resty/core.so'
machine # [   48.221697] nginx[1089]:   no file './lib/lua/5.1/loadall.so'
machine # [   48.222500] nginx[1089]:   no file './lib/lua/5.1/resty.so'
machine # [   48.223277] nginx[1089]:   no file './resty.so'
machine # [   48.223995] nginx[1089]:   no file './lib/lua/5.1/loadall.so') in /nix/store/jairm365ajddr947vbz8ygd5gk72rmb5-nginx.conf:50
```
