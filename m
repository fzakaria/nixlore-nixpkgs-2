From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeek: update patch and cleanup
Date: Thu, 25 Feb 2021 10:18:24 +0000
Message-ID: <114300.rc582711822@nixpkgs.nixlore.dev>
In-Reply-To: <114300.patch.5895664bcef4@nixpkgs.nixlore.dev>
References: <114300@nixpkgs.nixlore.dev> <114300.patch.5895664bcef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114300#discussion_r582711822
X-GitHub-Login: SuperSandro2000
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

If we use substituteInPlace we get a warning if the pattern does not match anything.
