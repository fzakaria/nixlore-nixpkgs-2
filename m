From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Matrix entry from manual does not work due to nginx' add_header restrictions
Date: Mon, 28 Jun 2021 13:36:48 +0000
Message-ID: <128506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128506
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[This manual section](https://nixos.org/manual/nixos/stable/index.html#module-services-matrix-synapse) does not work on my 21.05 system. The reason is that the nginx config check does not pass, due to nested `add_header` directives overriding external `add_header` directives. This error output is generated:

```
==================== Results ===================

>> Problem: [add_header_redefinition] Nested "add_header" drops parent headers.
Description: "add_header" replaces ALL parent headers. See documentation: http://nginx.org/en/docs/http/ngx_http_headers_module.html#add_header
Additional info: https://github.com/yandex/gixy/blob/master/docs/en/plugins/addheaderredefinition.md
Reason: Parent headers "x-frame-options", "x-xss-protection", "x-content-type-options" was dropped in current level
Pseudo config:

server {
        server_name tu-clausthal.de;

        location = /.well-known/matrix/client {
                add_header Content-Type application/json;
                add_header Access-Control-Allow-Origin *;
        }

        location = /.well-known/matrix/server {
                add_header Content-Type application/json;
        }
}
add_header Strict-Transport-Security max-age=63072000; includeSubdomains; preload;
add_header Feature-Policy fullscreen  'self'; notifications 'self'; push 'self'; sync-xhr 'self';;
add_header Referrer-Policy same-origin;
add_header X-Content-Type-Options nosniff;
add_header X-Frame-Options DENY;
add_header X-XSS-Protection 1; mode=block;

==================== Summary ===================
Total issues:
    Unspecified: 0
    Low: 0
    Medium: 2
    High: 0
```

**To Reproduce**
Follow the manual entry while simultaneously setting any sane and recommended `add_header` setting in nginx, like `services.nginx.appendHttpConfig = "add_header Strict-Transport-Security "max-age=63072000; includeSubdomains; preload";`


**Expected behavior**
The configuration can be build

**Additional context**
For good measure, a bunch of `add_header` directives should be in place on any nginx. It would be good to allow this kind of "problem" in the nginx config.

**Notify maintainers**
@globin , @fpletz 

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128506
