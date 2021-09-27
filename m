From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Mon, 27 Sep 2021 06:02:47 +0000
Message-ID: <138274.c927556506@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-927556506
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have worked about one year ago:
~~~
  installPhase = ''
    runHook preInstall
    dune install --sections=lib,stublibs --libdir=$OCAMLFIND_DESTDIR $pname
    dune install --sections=lib_root,bin,doc,man --prefix=$out $pname
    ln -s $OCAMLFIND_DESTDIR/coq/plugins $out/lib/coq/
    runHook postInstall
  '';
~~~
