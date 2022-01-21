From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blop-plugins: init at 0.2.8
Date: Fri, 21 Jan 2022 09:06:18 +0000
Message-ID: <152820.c1018314126@nixpkgs.nixlore.dev>
In-Reply-To: <152820@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820#issuecomment-1018314126
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess these are perfect the way they are :)

Jan 21, 2022 04:32:43 Bobby Rong ***@***.***>:

> ***@***.**** commented on this pull request.
> 
> Looks like the package has no new release since 2004, not sure if that is expected... :(
> 
> ----------------------------------------
> 
> In pkgs/applications/audio/blop-plugins/default.nix[https://github.com/NixOS/nixpkgs/pull/152820#discussion_r789324674]:
> 
>> @@ -0,0 +1,33 @@

> +{ lib, stdenv, fetchurl, ladspa-sdk, pkgs, ... }:

> ⬇️ Suggested change
> -{ lib, stdenv, fetchurl, ladspa-sdk, pkgs, ... }:

> +{ lib, stdenv, fetchurl, ladspa-sdk }:

> ----------------------------------------
> 
> In pkgs/applications/audio/blop-plugins/default.nix[https://github.com/NixOS/nixpkgs/pull/152820#discussion_r789325263]:
> 
>> @@ -0,0 +1,33 @@

> +{ lib, stdenv, fetchurl, ladspa-sdk, pkgs, ... }:

> +

> +stdenv.mkDerivation rec {

> +  pname = "blop-plugins";

> +  version = "0.2.8";

> +

> +  src = fetchurl {

> +    url = "http://prdownloads.sourceforge.net/blop/blop-${version}.tar.gz?download";

> ⬇️ Suggested change
> -    url = "http://prdownloads.sourceforge.net/blop/blop-${version}.tar.gz?download";

> +    url = "mirror://sourceforge/blop/blop-${version}.tar.gz";

> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/152820#pullrequestreview-859072337], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AAAUX2G2PWFMO2ORCTSDOB3UXDHVTANCNFSM5LAND3KQ].
> Triage notifications on the go with GitHub Mobile for iOS[https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675] or Android[https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub].
> You are receiving this because you authored the thread. [data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEEAAABBCAYAAACO98lFAAAAAXNSR0IArs4c6QAAAARzQklUCAgICHwIZIgAAAAnSURBVHic7cEBDQAAAMKg909tDjegAAAAAAAAAAAAAAAAAAAAALg3QkUAAR85m+QAAAAASUVORK5CYII=###24x24:true###][Tracking image][https://github.com/notifications/beacon/AAAUX2AOLISEJFTPZBRFHI3UXDHVTA5CNFSM5LAND3K2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOGM2GOUI.gif]
>
