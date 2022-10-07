From: "shnarazk" <shnarazk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cbqn: 0.pre+date=2022-05-06 -> 0.pre+date=2022-10-04
Date: Fri, 07 Oct 2022 06:27:57 +0000
Message-ID: <194827.c1271165686@nixpkgs.nixlore.dev>
In-Reply-To: <194827@nixpkgs.nixlore.dev>
References: <194827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194827#issuecomment-1271165686
X-GitHub-Login: shnarazk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 
On x86_64-darwin, we got an error, https://github.com/NixOS/nixpkgs/pull/194827/checks?check_run_id=8754909160 .
I think we need the following to fix it:
```diff
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
 
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
-  ];
+  ] ++ lib.optionals stdenv.isDarwin [ "LD_LIBS=-ldl" "LD_LIBS=-lffi" ];
 
   preBuild = ''
     # Purity: avoids git downloading bytecode files

```

Please check https://github.com/dzaima/CBQN/issues/26.
