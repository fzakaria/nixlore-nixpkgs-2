From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Wed, 23 Jun 2021 02:20:13 +0000
Message-ID: <127736.c866469977@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-866469977
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was a superficial error hiding the following error
```
mapOffset relHostOffset
+ local -r pkg='/nix/store/y8j86z5r2a604ir8hckk30fvbgy5frr4-xz-5.2.5-bin'
+ local -r inputOffset=relHostOffset
+ declare -a envHostHostHooks= envHostTargetHooks=
+ local -r hostOffset=-1
+ (( "$inputOffset" <= 0 ))
          if (( "$inputOffset" <= 0 )); then
                ^
/nix/store/9zrxgrc25zb33pj1nhkga60wajzjmbj3-bootstrap-stage3-stdenv-darwin/setup:402: fatal: Invalid integer constant 'relHostOffset'
```
I have to say I'm a little puzzled at the mapOffset function being called with arguments that are variables that are not expanded. Here is the map offset function
```
    # The current package's host and target offset together
    # provide a <=-preserving homomorphism from the relative
    # offsets to current offset
    local mapOffsetResult
    function mapOffset() {
        local -r inputOffset="$1"
        if (( "$inputOffset" <= 0 )); then
            local -r outputOffset=$(( inputOffset + hostOffset ))
        else
            local -r outputOffset=$(( inputOffset - 1 + targetOffset ))
        fi
        mapOffsetResult="$outputOffset"
    }
```
and it's being called like
```
local relHostOffset
... (doing stuff with relHostOffset)
        mapOffset relHostOffset
```
I don't understand why it's not `mapOffset "$relHostOffset"`
I'm going to give it a try
