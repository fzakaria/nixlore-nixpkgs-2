From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications use Windows style regardless of style selected in KDE settings
Date: Mon, 12 Oct 2020 04:29:20 +0000
Message-ID: <98268.c706851884@nixpkgs.nixlore.dev>
In-Reply-To: <98268@nixpkgs.nixlore.dev>
References: <98268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98268#issuecomment-706851884
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran with `QT_DEBUG_PLUGINS=1` and found this:

```
Cannot load library /nix/store/0mpi3gn7v5hah1h2lc5my3a0n7rfzngh-breeze-qt5-5.18.5-bin/lib/qt-5.14.2/plugins/styles/breeze.so: (/nix/store/g6r4b8vmj30v5a6cjwxz936h90xcxj7m-qtdeclarative-5.14.2/lib/libQt5Quick.so.5: undefined symbol: _ZN4QRhi10newSamplerEN11QRhiSampler6FilterES1_S1_NS0_11AddressModeES2_, version Qt_5_PRIVATE_API)
QLibraryPrivate::loadPlugin failed on "/nix/store/0mpi3gn7v5hah1h2lc5my3a0n7rfzngh-breeze-qt5-5.18.5-bin/lib/qt-5.14.2/plugins/styles/breeze.so" : "Cannot load library /nix/store/0mpi3gn7v5hah1h2lc5my3a0n7rfzngh-breeze-qt5-5.18.5-bin/lib/qt-5.14.2/plugins/styles/breeze.so: (/nix/store/g6r4b8vmj30v5a6cjwxz936h90xcxj7m-qtdeclarative-5.14.2/lib/libQt5Quick.so.5: undefined symbol: _ZN4QRhi10newSamplerEN11QRhiSampler6FilterES1_S1_NS0_11AddressModeES2_, version Qt_5_PRIVATE_API)"
```

Those are some annoyingly long lines, but the relevant bit is the loading of `breeze.so` complaining about an undefined symbol with this name:

```console
> c++filt _ZN4QRhi10newSamplerEN11QRhiSampler6FilterES1_S1_NS0_11AddressModeES2_
QRhi::newSampler(QRhiSampler::Filter, QRhiSampler::Filter, QRhiSampler::Filter, QRhiSampler::AddressMode, QRhiSampler::AddressMode)
```
