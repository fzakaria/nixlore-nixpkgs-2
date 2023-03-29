From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] zabbix: Add support for zabbix v6, update v5 and v4 to latest versions
Date: Wed, 29 Mar 2023 07:52:03 +0000
Message-ID: <223592.rc1151529306@nixpkgs.nixlore.dev>
In-Reply-To: <223592.rc1151242370@nixpkgs.nixlore.dev>
References: <223592@nixpkgs.nixlore.dev> <223592.rc1151242370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223592#discussion_r1151529306
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/zabbix/versions.nix b/pkgs/servers/monitoring/zabbix/versions.nix
> @@ -1,11 +1,18 @@
>  generic: {
> +  v60 = generic {
> +    version = "6.0.14";
> +    sha256 = "sha256-YxrVl12OBxkB/cEvlGR+mV7bTBe6nRi71wLCtZPCzlg=";
> +    vendorSha256 = null;

It probably shouldn't but I wasn't able to generate one locally. I tried to set the `vendorSha256 = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";` or `vendorSha256 = "";` but I am still just getting this error and no vendorSha256 is generated:

```
vendor folder exists, please set 'vendorHash = null;' or 'vendorSha256 = null;' in your expression
error: builder for '/nix/store/24myn094i2j78msvqpp4d8fzm56pr5g6-zabbix-agent2-6.0.14-go-modules.drv' failed with exit code 10;
       last 10 log lines:
       > m4/iconv.m4:32: LIBICONV_CHECK_CONFIG is expanded from...
       > configure.ac:1943: the top level
       > configure.ac:2079: warning: AC_OUTPUT should be used without arguments.
       > configure.ac:2079: You should run autoupdate.
       > autoreconf: running: /nix/store/ll49vj2rhikkz6ldqd8adkny542cyqd9-autoconf-2.71/bin/autoheader --force
       > autoreconf: running: automake --add-missing --copy --force-missing
       > autoreconf: Leaving directory '.'
       > configuring
       > building
       > vendor folder exists, please set 'vendorHash = null;' or 'vendorSha256 = null;' in your expression
       For full logs, run 'nix log /nix/store/24myn094i2j78msvqpp4d8fzm56pr5g6-zabbix-agent2-6.0.14-go-modules.drv'.
error: 1 dependencies of derivation '/nix/store/rv8cvyyr1iv5nhiv0j8ggj92wpf51i4p-zabbix-agent2-6.0.14.drv' failed to build
error: build of '/nix/store/27r1vckr42707vwi949s8i9mlll0c13n-zabbix-web-6.0.14.drv', '/nix/store/9im06panab0iskkjxqrirgb4r6kh4jp3-zabbix-proxy-6.0.14.drv', '/nix/store/j1wzhhm64739s20pc762fp6h2m0rymnz-zabbix-server-6.0.14.drv', '/nix/store/rrzk55nl8rdmqyzqkc2jyw1qnxryim92-zabbix-proxy-6.0.14.drv', '/nix/store/rv8cvyyr1iv5nhiv0j8ggj92wpf51i4p-zabbix-agent2-6.0.14.drv', '/nix/store/v38p3r4dxm1k9wlvlbjcmgy6mzbylq69-zabbix-proxy-6.0.14.drv', '/nix/store/z08m2pd66kfhhdaqwhyin1k01kkl7cp2-zabbix-server-6.0.14.drv' failed
```

Am I doing something wrong? Thanks!
