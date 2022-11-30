From: "vincentbernat" <vincentbernat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Certain nginx modules fail to build
Date: Wed, 30 Nov 2022 19:49:55 +0000
Message-ID: <182935.c1332663650@nixpkgs.nixlore.dev>
In-Reply-To: <182935@nixpkgs.nixlore.dev>
References: <182935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182935#issuecomment-1332663650
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error I get is `error: derivation contains an illegal reference specifier '/nix/store/iac2im07w0ajxwmk2nc1863pcp96ghsq-ipscrub/ipscrub'`. From the source code, the problem is not that this reference is there, it's that the reference should be a store path or the symbolic name of the output of the derivation. And such a path is not a store path (as defined by the `isStorePath` function). I have looked for a function returning the store path for any file in the store, but I didn't find one.
