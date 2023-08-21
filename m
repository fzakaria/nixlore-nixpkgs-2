From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smuxi: init at unstable-2023-07-01
Date: Mon, 21 Aug 2023 16:21:48 +0000
Message-ID: <249831.rc1300352695@nixpkgs.nixlore.dev>
In-Reply-To: <249831.r1587406589@nixpkgs.nixlore.dev>
References: <249831@nixpkgs.nixlore.dev> <249831.r1587406589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249831#discussion_r1300352695
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/smuxi/default.nix b/pkgs/applications/networking/instant-messengers/smuxi/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +    makeWrapper "${mono}/bin/mono" "$out/bin/smuxi-frontend-gnome" \
> +      --add-flags "$out/lib/smuxi/smuxi-frontend-gnome.exe" \
> +      --prefix MONO_GAC_PREFIX : ${if guiSupport then gtk-sharp-2_0 else ""} \
> +      --prefix ${runtimeLoaderEnvVariableName} : ${lib.makeLibraryPath [
> +                                                   gettext
> +                                                   glib
> +                                                   gtk-sharp-2_0 gtk-sharp-2_0.gtk gdk-pixbuf gnome2.pango

```suggestion
                                                   gtk-sharp-2_0 gtk-sharp-2_0.gtk gdk-pixbuf pango
```
