From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] spidermonkey: update to 102 and fix build under macOS
Date: Tue, 09 Aug 2022 13:39:58 +0000
Message-ID: <179822.rc941354524@nixpkgs.nixlore.dev>
In-Reply-To: <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
References: <179822@nixpkgs.nixlore.dev> <179822.patch.78c990c41186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179822#discussion_r941354524
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
> @@ -0,0 +1,188 @@
> [...]
> +    url = "mirror://mozilla/firefox/releases/${version}esr/source/firefox-${version}esr.source.tar.xz";
> +    inherit hash;
> +  };
> +
> +  patches = lib.optionals (lib.versionAtLeast version "102") [
> +    # use pkg-config at all systems
> +    ./always-check-for-pkg-config.patch
> +    ./allow-system-s-nspr-and-icu-on-bootstrapped-sysroot.patch

```suggestion
    ./allow-system-s-nspr-and-icu-on-bootstrapped-sysroot.patch
    
    # Patches required by GJS
    # https://discourse.gnome.org/t/gnome-43-to-depend-on-spidermonkey-102/10658

    # Install ProfilingCategoryList.h
    (fetchpatch {
      url = "https://hg.mozilla.org/releases/mozilla-esr102/raw-rev/33147b91e42b79f4c6dd3ec11cce96746018407a";
      sha256 = "sha256-xJFJZMYJ6P11HQDZbr48GFgybpAeVcu3oLIFEyyMjBI=";
    })

    # Fix embeder build
    (fetchpatch {
      url = "https://hg.mozilla.org/releases/mozilla-esr102/raw-rev/1fa20fb474f5d149cc32d98df169dee5e6e6861b";
      sha256 = "sha256-eCisKjNxy9SLr9KoEE2UB26BflUknnR7PIvnpezsZeA=";
    })
```
