From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Tue, 07 Mar 2023 01:27:21 +0000
Message-ID: <219104.c1457332653@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1457332653
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply rebuilding with MKL cuts it down 5.8sec (for comparison, under the current load `torch-bin` runs at 6.3sec, so we're pretty much the same)
```
❯ nix-shell ~/Sources/nixpkgs/torch-mkl.nix --command "pianotrans cut_liszt.opus"
Queue: cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/4m5cma4gm6f8n9g217l03p9w26hfvm2h-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to cut_liszt.opus.mid
Transcribe time: 5.859 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
❯ cat ~/Sources/nixpkgs/torch-mkl.nix
with (import ./. {
  config.allowUnfree = true;
}
);

let
  torch = python3Packages.torch.override
    {
      blas = blas.override {
        blasProvider = mkl;
      };
      # lapack = lapack.override {
      #   lapackProvider = mkl;
      # };
    };
in
mkShell {
  packages = [
    (pianotrans.override { python3 = python3.override { packageOverrides = self: super: { inherit torch; }; }; })
  ];
}
```
`torch-bin` on `x86_64-linux` statically links BLAS and LAPACK pieces from MKL,some sgemm from MKL, etc
