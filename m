From: "ryota-ka" <ryota-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.dockerTools: missing /tmp
Date: Mon, 08 Apr 2024 09:03:02 +0000
Message-ID: <257172.c2042231413@nixpkgs.nixlore.dev>
In-Reply-To: <257172@nixpkgs.nixlore.dev>
References: <257172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257172#issuecomment-2042231413
X-GitHub-Login: ryota-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Thank you for reviewing #301755!

After some experiments, I've found that the following simple snippet just does the trick.

```nix
let
  tmp = pkgs.runCommand "tmp" { } ''
    mkdir $out
    mkdir -m 1777 $out/tmp
  '';
in
dockerTools.buildLayeredImage {
  contents = [
    tmp
  ];
}
```

Do you think it makes sense to add such a trivial derivation under `pkgs.dockerTools`?
(a bikeshed problem: should it be named as `tmp`, `tmpdir`, or `tmpDir`?)
