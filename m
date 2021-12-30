From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nginx packages
Date: Thu, 30 Dec 2021 15:20:13 +0000
Message-ID: <152566.c1003073398@nixpkgs.nixlore.dev>
In-Reply-To: <152566@nixpkgs.nixlore.dev>
References: <152566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152566#issuecomment-1003073398
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nginxQuic` fails to build for me like this:
```
checking for struct dirent.d_namlen ... not found
checking for struct dirent.d_type ... found
checking for sysconf(_SC_NPROCESSORS_ONLN) ... found
checking for sysconf(_SC_LEVEL1_DCACHE_LINESIZE) ... found
checking for openat(), fstatat() ... found
checking for getaddrinfo() ... found
configuring additional modules
adding module in /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp
 + ngx_rtmp_module was configured
adding module in /nix/store/6pb7j6kymf3y4xs5blp3g8mwin2j22kk-dav
 + ngx_http_dav_ext_module was configured
adding module in /nix/store/y39g23fn8ikzcd1iy3b1bclqwjk2qmxd-moreheaders
 + ngx_http_headers_more_filter_module was configured
checking for PCRE library ... not found
checking for PCRE library in /usr/local/ ... not found
checking for PCRE library in /usr/include/pcre/ ... not found
checking for PCRE library in /usr/pkg/ ... not found
checking for PCRE library in /opt/local/ ... not found

./configure: error: the HTTP rewrite module requires the PCRE library.
You can either disable the module by using --without-http_rewrite_module
option, or install the PCRE library into the system, or build the PCRE library
statically from the source with nginx by using --with-pcre=<path> option.

builder for '/nix/store/bzhyzialaf9fvdn48xk1n2cf9i5s12gh-nginx-1.21.5-quic.drv' failed with exit code 1
```
