From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: detect duplicate modules
Date: Wed, 14 Dec 2022 12:28:47 +0000
Message-ID: <206061.rc1048409189@nixpkgs.nixlore.dev>
In-Reply-To: <206061.rc1048375131@nixpkgs.nixlore.dev>
References: <206061@nixpkgs.nixlore.dev> <206061.rc1048375131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061#discussion_r1048409189
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -248,6 +266,7 @@ in
>    };
>  
>    modsecurity-nginx = {
> +    name = "modsecurity";

Also FYI nginx doesn't seem to build with `modsecurity`:

```
/nix/store/gsk4ig21jd7q5q0sa8dlrn9lm64jlck1-modsecurity-2.9.6-nginx/nginx/modsecurity/ngx_http_modsecurity.c: In function 'ngx_http_modsecurity_save_headers_in':
/nix/store/gsk4ig21jd7q5q0sa8dlrn9lm64jlck1-modsecurity-2.9.6-nginx/nginx/modsecurity/ngx_http_modsecurity.c:382:39: error: 'ngx_http_headers_in_t' has no member named 'cookies'; did you mean 'cookie'?
  382 |     if (ngx_array_init(&r->headers_in.cookies, r->pool, 2,
      |                                       ^~~~~~~
      |                                       cookie
In file included from /nix/store/gsk4ig21jd7q5q0sa8dlrn9lm64jlck1-modsecurity-2.9.6-nginx/nginx/modsecurity/../../standalone/api.h:23,
                 from /nix/store/gsk4ig21jd7q5q0sa8dlrn9lm64jlck1-modsecurity-2.9.6-nginx/nginx/modsecurity/ngx_http_modsecurity.c:25:
At top level:
/nix/store/gsk4ig21jd7q5q0sa8dlrn9lm64jlck1-modsecurity-2.9.6-nginx/nginx/modsecurity/../../apache2/modsecurity.h:138:13: error: 'geo_lock_name' defined but not used [-Werror=unused-variable]
  138 | static char geo_lock_name[L_tmpnam];
      |             ^~~~~~~~~~~~~
/nix/store/gsk4ig21jd7q5q0sa8dlrn9lm64jlck1-modsecurity-2.9.6-nginx/nginx/modsecurity/../../apache2/modsecurity.h:137:13: error: 'auditlog_lock_name' defined but not used [-Werror=unused-variable]
  137 | static char auditlog_lock_name[L_tmpnam];
      |             ^~~~~~~~~~~~~~~~~~
cc1: all warnings being treated as errors
```
