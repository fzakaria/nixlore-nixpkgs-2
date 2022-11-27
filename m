From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: migrate to torch source builds; torchaudio: init at 0.13.0
Date: Sun, 27 Nov 2022 03:02:35 +0000
Message-ID: <203136.c1328159706@nixpkgs.nixlore.dev>
In-Reply-To: <203136@nixpkgs.nixlore.dev>
References: <203136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203136#issuecomment-1328159706
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get a bit further by adding the include path for openfst as well:
```diff
--- a/pkgs/development/python-modules/torchaudio/default.nix
+++ b/pkgs/development/python-modules/torchaudio/default.nix
@@ -116,6 +116,11 @@ buildPythonPackage {
     kaldi = kaldi';
   };
 
+  NIX_CFLAGS_COMPILE = [
+    "-I${lib.getDev kaldi'}/include/kaldi"
+    "-I${lib.getDev kaldi'}/include/openfst"
+  ];
+
   meta = with lib; {
     changelog = "https://github.com/pytorch/audio/releases/tag/v${version}";
     description = "Data manipulation and transformation for audio signal processing, powered by PyTorch";
```
But then I encountered this error:
```
/build/source/torchaudio/csrc/kaldi.cpp:20:53: error: no matching function for call to ‘kaldi::VectorBase<float>::VectorBase(const at::Tensor&)’
   20 |   ::kaldi::VectorBase<::kaldi::BaseFloat> input(wave);
      |                                                     ^
In file included from /nix/store/g29h1jj0vi14585iv7nb35vbcwqj05vs-kaldi-2022-03-06-dev/include/kaldi/base/kaldi-error.h:35,
                 from /nix/store/g29h1jj0vi14585iv7nb35vbcwqj05vs-kaldi-2022-03-06-dev/include/kaldi/feat/pitch-functions.h:32,
                 from /build/source/torchaudio/csrc/kaldi.cpp:2:
/nix/store/g29h1jj0vi14585iv7nb35vbcwqj05vs-kaldi-2022-03-06-dev/include/kaldi/matrix/kaldi-vector.h:398:34: note: candidate: ‘kaldi::VectorBase<Real>::VectorBase(const kaldi::VectorBase<Real>&) [with Real = float]’
  398 |   KALDI_DISALLOW_COPY_AND_ASSIGN(VectorBase);
      |                                  ^~~~~~~~~~
```
