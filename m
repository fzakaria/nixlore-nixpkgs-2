From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: make toDerivation x always work when isStorePath x
Date: Mon, 26 Apr 2021 15:59:39 +0000
Message-ID: <119406.c826954116@nixpkgs.nixlore.dev>
In-Reply-To: <119406@nixpkgs.nixlore.dev>
References: <119406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119406#issuecomment-826954116
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already done by `isStorePath`:
```
> lib.strings.isStorePath [ 1 2 3 4 5 ]
false
```
The issue I'm fixing is only the edge case where you would pass a list like `[ hello ]` or `[ "/nix/store/" "n58zy0srl2zj8s4ydf8wz7dsvkq2ad6w-hello-2.10" ]` which appear to be a valid store path after being coerced to a string. In this case the type check for `lib.types.package` would succeed (because it uses `isStorePath`), but the actual `toDerivation` in the merge operation of the type would fail.

I'm not sure that it's necessarily a good thing you can pass lists here, but the impact is somewhat limited since the resulting coerced string needs to be of a certain form to type check. If we wanted to rewrite the type check however, we'd likely want to get rid of the string coercion, but this is a more sensitive thing to do than my fix, as you'd need to be careful not to break existing configurations.

For reference, this is the definition of the `package` type:

<https://github.com/NixOS/nixpkgs/blob/d01c15e4d4c00f3feabea0e9ea944d2d36429d36/lib/types.nix#L330-L337>
