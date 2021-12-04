From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtree: init at 2.0.0
Date: Sat, 04 Dec 2021 16:46:38 +0000
Message-ID: <148567.c986056583@nixpkgs.nixlore.dev>
In-Reply-To: <148567@nixpkgs.nixlore.dev>
References: <148567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148567#issuecomment-986056583
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All 3 packages have tests that can be enabled. These should enable them:

For elfio
```
+  buildInputs = [ boost ];
+
+  cmakeFlags = [ "-DELFIO_BUILD_TESTS=ON" ];
+
+  doCheck = true;
+
```

For termcolor
```
  nativeBuildInputs = [ cmake ];

  cmakeFlags = [ "-DTERMCOLOR_TESTS=ON" ];

  doCheck = true;

  checkPhase = ''
    ./test_termcolor
  '';
```

For libtree
```
  cmakeFlags = [ "-DLIBTREE_BUILD_TESTS=ON" ];

  doCheck = true;

  nativeBuildInputs = [ cmake gtest ];
```

Termcolor license is inaccurate, it should be bsd3: https://github.com/ikalnytskyi/termcolor/blob/master/LICENSE 

> https://github.com/ikalnytskyi/termcolor

> It's licensed under the BSD (3-clause) License. That basically means: do whatever you want as long as copyright sticks around. 

And this makes the bundling feature use nix's chrpath and strip instead of $PATH. DIdn't seem to deal well with nixos though.
```
  prePatch = ''
    substituteInPlace src/main.cpp \
      --replace "std::string strip = \"strip\";" "std::string strip = \"${binutils.out}/bin/strip\";" \
      --replace "std::string chrpath = \"chrpath\";" "std::string chrpath = \"${chrpath.out}/bin/chrpath\";"
  '';
```
