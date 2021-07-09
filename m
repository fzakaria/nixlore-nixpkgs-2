From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] psi-plus: add more build options
Date: Fri, 09 Jul 2021 10:47:13 +0000
Message-ID: <129710.rc666857856@nixpkgs.nixlore.dev>
In-Reply-To: <129710.patch.f8c62c3ac183@nixpkgs.nixlore.dev>
References: <129710@nixpkgs.nixlore.dev> <129710.patch.f8c62c3ac183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129710#discussion_r666857856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
> @@ -21,20 +43,30 @@ mkDerivation rec {
> [...]
> +      usrsctp
> +    ]
> +    ++ lib.optionals voiceMessagesSupport [
> +      gst_all_1.gst-plugins-base
> +      gst_all_1.gst-plugins-good
> +    ]
> +    ++ lib.optional (chatType == "webkit") qtwebkit
> +    ++ lib.optional (chatType == "webengine") qtwebengine;

```suggestion
  buildInputs = [
    qtbase qtmultimedia qtx11extras
    libidn qca-qt5 libXScrnSaver hunspell
    libsecret libgcrypt libotr html-tidy libgpgerror libsignal-protocol-c
    usrsctp
  ] ++ lib.optionals voiceMessagesSupport [
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
  ] ++ lib.optional (chatType == "webkit") qtwebkit
  ++ lib.optional (chatType == "webengine") qtwebengine;
```
