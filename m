From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authenticator: init at 4.0.3
Date: Sun, 02 May 2021 22:50:18 +0000
Message-ID: <121542.rc624792769@nixpkgs.nixlore.dev>
In-Reply-To: <121542.patch.96567bb1ff10@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev> <121542.patch.96567bb1ff10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542#discussion_r624792769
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

Even though these are exactly the same, `fetchpatch` fails with
```
can't find file to patch at input line 807
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- a/ext/gtk/gtkconfig.h
|+++ b/ext/gtk/gtkconfig.h
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored
```
Does `fetchpatch` not support creating files?
