From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Mon, 03 May 2021 10:19:15 +0000
Message-ID: <121542.rc624997077@nixpkgs.nixlore.dev>
In-Reply-To: <121542.rc624792769@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev> <121542.rc624792769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#discussion_r624997077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/authenticator/default.nix b/pkgs/applications/misc/authenticator/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    # See https://gitlab.gnome.org/World/Authenticator/-/blob/master/build-aux/com.belmoussaoui.Authenticator.Devel.json
> +    (gst_all_1.gst-plugins-good.overrideAttrs (old: {
> +      patches = [
> +        #(fetchpatch {
> +        #  url = "https://gitlab.gnome.org/World/Authenticator/-/raw/master/build-aux/767.patch";
> +        #  sha256 = "1g3zkfs248p8wvrvplwrl38vylqsafv6vapfr1nj5kg7ndfrgilf";
> +        #})
> +        ./767.patch

> Actually, `"${src}/build-aux/767.patch"` might even work.

It works and I really like it. But is it preferable even though it will cause another rebuild whenever authenticator is updated?
