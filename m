From: "GTrunSec" <GTrunSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: update patch and cleanup
Date: Fri, 26 Feb 2021 01:16:00 +0000
Message-ID: <114300.rc583317117@nixpkgs.nixlore.dev>
In-Reply-To: <114300.rc582711822@nixpkgs.nixlore.dev>
References: <114300@nixpkgs.nixlore.dev> <114300.rc582711822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114300#discussion_r583317117
X-GitHub-Login: GTrunSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/zeek/script.nix b/pkgs/applications/networking/ids/zeek/script.nix
> @@ -1,69 +1,12 @@
> -{coreutils}:
> +{ coreutils }:
>  ''
> -   sed -i 's|/bin/mv|${coreutils}/bin/mv|' scripts/base/frameworks/logging/writers/ascii.zeek
> -   sed -i 's|/bin/mv|${coreutils}/bin/mv|' scripts/policy/misc/trim-trace-file.zeek
> -   sed -i 's|/bin/cat|${coreutils}/bin/cat|' scripts/base/frameworks/notice/actions/pp-alarms.zeek
> -   sed -i 's|/bin/cat|${coreutils}/bin/cat|' scripts/base/frameworks/notice/main.zeek
> +  sed -i 's|/bin/rm|${coreutils}/bin/rm|' scripts/policy/misc/trim-trace-file.zeek

@SuperSandro2000  please, review again. I think got all things in the right.
such as:
```
/nix/store/ypsd29c5hgj1x7xz5ddffanxw5d8fh7b-coreutils-8.32/bin/cat %s %s | %s -t -oi && /nix/store/yp
sd29c5hgj1x7xz5ddffanxw5d8fh7b-coreutils-8.32/bin/rm 
```
