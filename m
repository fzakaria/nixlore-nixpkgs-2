From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cudnn: skip libcudnn_cnn_infer.so, instead of removing
Date: Fri, 28 Aug 2020 20:18:21 +0000
Message-ID: <96563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96563
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed to build the CUDNN samples, so we should make sure it
winds up in $out/lib. The library is too big to support patchelf, so
we need to skip it. Most programs will still get the opengl path
because it also links to other libraries.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96563
base-commit: a8bd5c1dc4456817ddf9b4d5df188627e3f1e70d
