From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris2: compiled executables are broken on Mac
Date: Sat, 25 Dec 2021 18:39:31 +0000
Message-ID: <151223.c1001059139@nixpkgs.nixlore.dev>
In-Reply-To: <151223@nixpkgs.nixlore.dev>
References: <151223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151223#issuecomment-1001059139
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
air:idris-template srid$ idris2 --paths
+ Working Directory      :: "/Users/srid/code/idris-template"
+ Source Directory       :: Nothing
+ Build Directory        :: "build"
+ Local Depend Directory :: "depends"
+ Output Directory       :: "build/exec"
+ Installation Prefix    :: "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1"
+ Extra Directories      :: [".", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/base-0.5.1", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/contrib-0.5.1", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/network-0.5.1", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/prelude-0.5.1", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/prelude-0.5.1", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/base-0.5.1"]
+ Package Directories    :: []
+ CG Library Directories :: ["/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib", "/Users/srid/code/idris-template"]
+ Data Directories       :: ["/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/support", "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/support"]
air:idris-template srid$
```

```
air:idris-template srid$ which idris2
/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/bin/idris2
air:idris-template srid$ more /nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/bin/idris2
#! /nix/store/3npg6a8nc5vpcyw98v085cmlz7f78kgs-bash-5.1-p12/bin/bash -e
export CHEZ=${CHEZ-'/nix/store/x09jcyffdc42zlkj0achk4ycpq1igxkh-chez-scheme-9.5.6/bin/scheme'}
export IDRIS2_LIBS=$IDRIS2_LIBS${IDRIS2_LIBS:+':'}'/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib'
export IDRIS2_DATA=$IDRIS2_DATA${IDRIS2_DATA:+':'}'/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/support'
export IDRIS2_PATH=$IDRIS2_PATH${IDRIS2_PATH:+':'}'/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/base-0.5.1:/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/contrib-0.5.1:/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/network-0.5.1:/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/prelude-0.5.1'
export DYLD_LIBRARY_PATH=$DYLD_LIBRARY_PATH${DYLD_LIBRARY_PATH:+':'}'/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/idris2-0.5.1/lib'
exec -a "$0" "/nix/store/3c286s013wsbb6f5mx3vpskfag8w6ql7-idris2-0.5.1/bin/.idris2-wrapped"  "$@"
air:idris-template srid$
```
