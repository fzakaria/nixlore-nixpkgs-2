From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: 0.6.18 -> 0.6.19
Date: Sat, 15 Oct 2022 12:52:42 +0000
Message-ID: <195119.c1279739914@nixpkgs.nixlore.dev>
In-Reply-To: <195119@nixpkgs.nixlore.dev>
References: <195119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195119#issuecomment-1279739914
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM. Builds and runs fine. But it does break the NixOS test `calibre-web.passthru.tests.calibre-web`:
> 
> ```shell
> customized # [  103.880495] systemd[1]: Starting Web app for browsing, reading and downloading eBooks stored in a Calibre database...
> customized # [  105.893071] y6wpp17a11ji62c5bgkgmbaqcczsv058-calibre-web-pre-start[975]: Error: in prepare, no such table: settings
> customized # [  105.896817] y6wpp17a11ji62c5bgkgmbaqcczsv058-calibre-web-pre-start[973]: Invalid Calibre library
> customized # [  105.902893] systemd[1]: calibre-web.service: Control process exited, code=exited, status=1/FAILURE
> customized # [  105.904641] systemd[1]: calibre-web.service: Failed with result 'exit-code'.
> ```
> Definition of `calibre-web-pre-start`:
> https://github.com/NixOS/nixpkgs/blob/dfe4cc1d918ca6526eb21e9f2ce9fde50af68ff6/nixos/modules/services/web-apps/calibre-web.nix#L133-L141
> 
> 

@kilianar Thanks for the review.

Should be fixed now.
