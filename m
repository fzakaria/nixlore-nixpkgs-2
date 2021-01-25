From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: Enable libxkbregistry
Date: Mon, 25 Jan 2021 16:48:28 +0000
Message-ID: <110773.c766951718@nixpkgs.nixlore.dev>
In-Reply-To: <110773@nixpkgs.nixlore.dev>
References: <110773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110773#issuecomment-766951718
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @primeos Do you know how much it adds in terms of closure size?

Right, I forgot to check and provide that information :o

Console output:
```console
$ # Before / without this PR:
$ for output in out dev doc; do nix path-info --size $(nix-build -A libxkbcommon.$output) && nix path-info --closure-size $(nix-build -A libxkbcommon.$output); done | column -t
/nix/store/ks6j3z7ycp9y246dw09pbhgrsci45a5j-libxkbcommon-1.0.3      449536
/nix/store/ks6j3z7ycp9y246dw09pbhgrsci45a5j-libxkbcommon-1.0.3      43429712
/nix/store/ckirmdja00wb209aqqlgwz9f3j0i1m11-libxkbcommon-1.0.3-dev  314272
/nix/store/ckirmdja00wb209aqqlgwz9f3j0i1m11-libxkbcommon-1.0.3-dev  43743984
/nix/store/h8gkpsx3bkl57j9mclmmiqvyh852lkfk-libxkbcommon-1.0.3-doc  1026736
/nix/store/h8gkpsx3bkl57j9mclmmiqvyh852lkfk-libxkbcommon-1.0.3-doc  1026736
$ # After / with this PR:
$ for output in out dev doc; do nix path-info --size $(nix-build -A libxkbcommon.$output) && nix path-info --closure-size $(nix-build -A libxkbcommon.$output); done | column -t
/nix/store/0ahpqm5ll42bbrkiw052gll8wv67mswh-libxkbcommon-1.0.3      512160
/nix/store/0ahpqm5ll42bbrkiw052gll8wv67mswh-libxkbcommon-1.0.3      45346264
/nix/store/fc0xcnyhj2amk47hjq7zaqgz6ngvpgiz-libxkbcommon-1.0.3-dev  339136
/nix/store/fc0xcnyhj2amk47hjq7zaqgz6ngvpgiz-libxkbcommon-1.0.3-dev  45685400
/nix/store/cq7ws1w9sc1ygi4zr0zlg23mc5admrw1-libxkbcommon-1.0.3-doc  1026736
/nix/store/cq7ws1w9sc1ygi4zr0zlg23mc5admrw1-libxkbcommon-1.0.3-doc  1026736
```

I forgot to mention that the libxml2 dependency which I added in the previous PR is only needed for `libxkbregistry` (I only realized that later while looking at `meson.build`). Luckily it isn't that big though:
```
+---/nix/store/4cny85dmpnfcfvmf7s50q90gn8pngna2-libxml2-2.9.10
|   +---/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35 [...]
|   +---/nix/store/lnjmyxgqq27dsmnc2sxwa7hn448bzc4k-zlib-1.2.11
|   |   +---/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35 [...]
|   +---/nix/store/4cny85dmpnfcfvmf7s50q90gn8pngna2-libxml2-2.9.10 [...]
```

The main contributor to the `libxml2` closure is `glibc` but that's obviously already in `libxkbcommon`'s closure anyway:
```console
$ nix path-info -S /nix/store/4cny85dmpnfcfvmf7s50q90gn8pngna2-libxml2-2.9.10
/nix/store/4cny85dmpnfcfvmf7s50q90gn8pngna2-libxml2-2.9.10	   34791952
$ nix path-info -S /nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35
/nix/store/gafigwfaimlziam6qhw1m8dz4h952g1n-glibc-2.32-35	   32938024
```

So I assume it should be fine.
