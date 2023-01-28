From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] python3Packages.tensorflow-io : init at 0.30.0
Date: Sat, 28 Jan 2023 19:40:45 +0000
Message-ID: <213214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213214
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

(A failing attempt to) Introduce `tensorflow-io` and its `tensorflow-io-gcs-filesystem` variant. Since recently, `tensorflow-io-gcs-filesystem` appears to have been declared a dependency for `tensorflow`:
- https://github.com/tensorflow/tensorflow/pull/53442
- https://github.com/tensorflow/tensorflow/commit/ef8f805801092c9b453d8450cf1398b5f5330c43
- https://github.com/tensorflow/io/issues/1591

At the moment of writing `tensorflow-io` is a blocker for https://github.com/NixOS/nixpkgs/pull/211173

###### Things done

- Steps before switching from DRAFT to PULL REQUEST
  - [x] Workaround the `rules_python` issue. Until https://github.com/tensorflow/io/issues/1763 has been addressed, we'll be, ourselves, patching `WORKSPACE` to use different `rules_python` release
  - [x] CUDA variables
  - [ ] `TF_HEADER_DIR` error (cannot reach it anymore, getting a new error): https://gist.github.com/e6c87938b92cce9e88b46a95f491106e
  - [ ] `go_sdk` error: https://gist.github.com/SomeoneSerge/9b77706f2ca7cec0f584f6c79a984765

- Built on platform(s)
  - [ ] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213214
base-commit: 19ed23124e3c5f72cc49137caea8bb3564aba950
