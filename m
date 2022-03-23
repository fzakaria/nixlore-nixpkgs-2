From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Wed, 23 Mar 2022 05:28:53 +0000
Message-ID: <164712.rc832861459@nixpkgs.nixlore.dev>
In-Reply-To: <164712.rc832837630@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.rc832837630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r832861459
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/tts/tts.patch b/pkgs/tools/audio/tts/tts.patch
> @@ -0,0 +1,12 @@
> [...]
> +index e3871874..3e3a881f 100644
> +--- a/requirements.txt
> ++++ b/requirements.txt
> +@@ -21,7 +21,6 @@ umap-learn==0.5.1
> + pandas
> + # deps for training
> + matplotlib
> +-tensorboardX

```patch
diff --git a/pkgs/tools/audio/tts/default.nix b/pkgs/tools/audio/tts/default.nix
index a7b0212a7b0..a15a29f9d57 100644
--- a/pkgs/tools/audio/tts/default.nix
+++ b/pkgs/tools/audio/tts/default.nix
@@ -57,6 +57,7 @@ python.pkgs.buildPythonApplication rec {
         ''-e 's/${package}.*[<>=]+.*/${package}/g' \''
       ) relaxedConstraints)}
     requirements.txt
+    sed -i '/tensorboardX/d' requirements.txt
   '';
 
   nativeBuildInputs = with python.pkgs; [
@@ -84,7 +85,6 @@ python.pkgs.buildPythonApplication rec {
     pyworld
     scipy
     soundfile
-    tensorboardx
     tensorflow
     torchaudio-bin
     tqdm

```
