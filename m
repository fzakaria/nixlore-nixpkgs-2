From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a way to declaratively install LibreOffice extensions
Date: Mon, 23 Oct 2023 22:39:08 +0000
Message-ID: <235416.c1776133033@nixpkgs.nixlore.dev>
In-Reply-To: <235416@nixpkgs.nixlore.dev>
References: <235416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235416#issuecomment-1776133033
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anomalocaridid The correct way of doing this is by making a `libreoffice.withPlugins`. You can see an example here:

https://github.com/NixOS/nixpkgs/blob/ff323ed355ff62795c79c3fed04c4ee06c641898/pkgs/applications/networking/cluster/nomad-autoscaler/default.nix#L88-L108

That said, it seems like this one has plugins that get auto-built as separate outputs of the same derivation. You'll probably need to replace the definition of the `plugins` with a hardcoded list of derivations each containing the extension's build.

Depending on where libreoffice exactly looks for its extensions, you may also need to adjust the `buildEnv` call so that the extensions get placed at the exact right place alongside the libreoffice binary. Looking from what @Mikilio said, I'd guess you'll probably need to make sure the files get placed in `/nix/store/[the buildenv package]/share/libreoffice/share/config`. If that doesn't work with minor variations, I'd suggest trying to `makeWrapper` with the environment variable `$BUNDLED_EXTENSIONS` as per [this piece code](https://github.com/LibreOffice/core/blob/926826e40955175a8c115472e0d2f6c7f2f1a453/desktop/source/deployment/manager/dp_manager.cxx#L378-L384) (though it's possible that this is a red herring, I'm not sure how to interpret [this other piece of code](https://github.com/LibreOffice/core/blob/926826e40955175a8c115472e0d2f6c7f2f1a453/scp2/source/ooo/profileitem_ooo.scp#L30-L37) and unfortunately don't have more time to investigate, you might end up needing to patch something if libreoffice both doesn't autodetect it, and doesn't already have an environment variable or the `-env=` flag that'd allow defining the place where extensions are looked up)

With this, you'll be able to install libreoffice with extensions with `environment.systemPackages = [ (pkgs.libreoffice.withPlugins (exts: [exts.texmaths])) ];`.

@Mikilio What you suggest is an alternative option. It is to install things globally in nixos, in an impure way. If possible, the solution above should be preferred, because it keeps purity, eg. because it would actually work with nix-shell.

However, if it turns out to be too hard to do, then as you say a nixos or home-manager module might be an easier solution, that just needs to copy the thing. Though TBH I'd personally feel better with it inside home-manager than nixpkgs upstream, as it seems better suited to that use case to me.
