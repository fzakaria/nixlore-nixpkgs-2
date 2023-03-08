From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Wed, 08 Mar 2023 11:36:00 +0000
Message-ID: <220017.c1460027477@nixpkgs.nixlore.dev>
In-Reply-To: <220017@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#issuecomment-1460027477
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To anyone possessing an `x86_64-darwin` machine, I think we need to see the difference between:
```bash
❯ cat << EOF > pianotrans-tests.nix
let
  # github:azuwis/nixpkgs/62b4df51ee3c01968ac2ac30831b1f989ab917f9
  nixpkgs = builtins.getFlake github:azuwis/nixpkgs/torch;
  pkgs = import nixpkgs { system = "x86_64-darwin"; };
  mkPy = mklDnnSupport: pkgs.python3.override
    {
      packageOverrides = self: super: { torch = super.torch.override { inherit mklDnnSupport; }; };
    };
in
{
  mklDnnOn = (pkgs.pianotrans.override {
    python3 = mkPy true;
  });
  mklDnnOff = (pkgs.pianotrans.override {
    python3 = mkPy false;
  });
}
EOF
❯ nix eval -f pianotrans-tests.nix mklDnnOff.outPath
"/nix/store/6zlk47rgzv6vck640vl5qi0fqmi4n18c-pianotrans-1.0.1"
❯ nix eval -f pianotrans-tests.nix mklDnnOn.outPath
"/nix/store/58mxcypwkn2idk89d6z9as66pm28j08h-pianotrans-1.0.1"
❯ wget https://github.com/azuwis/pianotrans/raw/master/test/cut_liszt.opus
❯ nix shell -f pianotrans-tests.nix mklDnnOn --command pianotrans cut_liszt.opus
...
Transcribe time: XX.XXX s
...
❯ nix shell -f pianotrans-tests.nix mklDnnOff --command pianotrans cut_liszt.opus
...
Transcribe time: YY.YYY s
...

</details>
