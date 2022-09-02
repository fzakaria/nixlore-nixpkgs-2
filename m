From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Fri, 02 Sep 2022 01:14:20 +0000
Message-ID: <169797.rc961210900@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc950828107@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc950828107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961210900
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +      virtualHosts."${cfg.localDomain}" = {
> +
> +        forceSSL = true;
> +        enableACME = true;
> +
> +        locations = {
> +          "= /favicon.ico".alias = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/favicon.ico";
> +          "/static/".alias = "${pkgs.weblate}/lib/${pkgs.python3.libPrefix}/site-packages/weblate/static/";

A rapid grep shows at least:
```
pkgs/servers/misc/navidrome/default.nix
26:  ui = callPackage ./ui {

pkgs/servers/gotify/default.nix
34:  ui = callPackage ./ui.nix { };
```
I imagine those are more involved, as they are most likely Node-generated static files.
Maybe `static` is not a good name as it could get confused with a statically-linked binary from what I see in nixpkgs, but `ui` is often used.

> Is there any existing replacement for the static part of Weblate? I don't see the use case.

There may be situations where you want to do `pkgs.runCommand "patch-static" ''cp -r ${pkgs.weblate.static} $out && do something with $out to patch it, e.g. a robots.txt, etc.` and pass it to `cfg.staticPackage` rather than patching the whole `pkgs.weblate`.

I have no strong feeling on this, it can be added later on if anyone has a real need for it, but most of the time, I see that people would appreciate having override options rather than locking them into a `let` expression ; in this case, overlaying the original weblate package would do the job as long as it is a reasonable patch.
