From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginxModules: some modules fail to build
Date: Thu, 18 Jun 2020 02:23:52 +0000
Message-ID: <90702.c645729857@nixpkgs.nixlore.dev>
In-Reply-To: <90702@nixpkgs.nixlore.dev>
References: <90702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90702#issuecomment-645729857
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote [this script](https://gist.github.com/gustavderdrache/0975b785eadac96ce16b66debd49903d) to try buildng each module against all three versions of nginx (stable, mainline, and unstable). The first batch of results (nginx stable) is as follows:

```
nginx/brotli: FAILURE
nginx/coolkit: OK
nginx/dav: OK
nginx/develkit: OK
nginx/echo: OK
nginx/fancyindex: OK
nginx/fastcgi-cache-purge: OK
nginx/fluentd: FAILURE
nginx/http_proxy_connect_module_v16: FAILURE
nginx/ipscrub: OK
nginx/limit-speed: OK
nginx/live: FAILURE
nginx/lua: OK
nginx/lua-upstream: FAILURE
nginx/modsecurity: OK
nginx/modsecurity-nginx: OK
nginx/moreheaders: OK
nginx/mpeg-ts: OK
nginx/naxsi: FAILURE
nginx/ngx_aws_auth: OK
nginx/opentracing: OK
nginx/pagespeed: OK
nginx/pam: OK
nginx/pinba: OK
nginx/push-stream: OK
nginx/rtmp: OK
nginx/set-misc: FAILURE
nginx/shibboleth: OK
nginx/sla: FAILURE
nginx/slowfs-cache: OK
nginx/sorted-querystring: OK
nginx/statsd: FAILURE
nginx/stream-sts: OK
nginx/sts: OK
nginx/subsFilter: OK
nginx/sysguard: OK
nginx/upstream-check: OK
nginx/upstream-tarantool: OK
nginx/url: OK
nginx/video-thumbextractor: OK
nginx/vts: OK
```

Of the failures:

- `brotli` fails with this message. I have no idea what it could mean.

  > error: moving build output '/nix/store/8w9qnrp28h16nd7plc5914yqk9vdfppz-ngx_brotli-src' from the sandbox to the Nix store: Permission denied

- `fluentd` fails with the below error, which seems like it might be a version incompatibility issue:

  > dereferencing pointer to incomplete type 'ngx_udp_connection_t' {aka 'struct ngx_udp_connection_s'}

- `http_proxy_connect_module_v16` doesn't support nginx 1.18 and thus fails to build. But given that 1.18 is the lowest version available in nixpkgs, does that mean this module should even be made available?

- `live` fails with an error I've never seen before from GCC:

  > error: 'memcmp' reading 16 bytes from a region of size 0 [-Werror=stringop-overflow=]

- `lua-upstream` fails for lack of a header:

  > fatal error: ngx_http_lua_api.h: No such file or directory

- `naxsi` seems to fail some kind of bounds check:

  > error: '\_\_builtin_strncpy' output truncated before terminating nul copying 17 bytes from a string of the same length [-Werror=stringop-truncation]

- `set-misc` is probably missing a `buildInput`?

  > error: ngx_devel_kit is required to build ngx_set_misc; please put it before ngx_set_misc.

- `sla` has floating-point related errors:

    > error: using integer absolute value function 'abs' when argument is of floating point type 'double' [-Werror=absolute-value]

- `statsd` has the aforementioned 404 problem.

`nginxMainline` is building currently; I'll paste the results as soon as I get them.
