From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] cc-wrapper: deunify clang/gcc handling of `-B` flag
Date: Wed, 12 Apr 2023 06:59:31 +0000
Message-ID: <225846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225846
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #225779
Closes #225780 

`NIX_CFLAGS_COMPILE+="v"`-then-`nuke-refs`-then-`diff` gives:

![screenshot-20230411-233347](https://user-images.githubusercontent.com/54836058/231371239-ba75de84-3a6b-4481-93f6-c1404b637dfd.png)

![screenshot-20230412-001109](https://user-images.githubusercontent.com/54836058/231379712-3b26025d-c5b2-4f70-8627-cdd114f29c35.png)

https://github.com/gcc-mirror/gcc/blob/5582ad0afb051a76231b2959487f4ef1746df283/gcc/gcc.cc#L549-L551

Which is implemented as:

![screenshot-20230412-001116](https://user-images.githubusercontent.com/54836058/231379721-8fa1665a-d866-4079-98ba-53024a35f4c8.png)

https://github.com/gcc-mirror/gcc/blob/5582ad0afb051a76231b2959487f4ef1746df283/gcc/gcc.cc#L6423-L6435

Which comes from:

![screenshot-20230412-001121](https://user-images.githubusercontent.com/54836058/231379732-de9f86fb-d691-465d-9184-ab023616b0f7.png)

https://github.com/gcc-mirror/gcc/blob/5582ad0afb051a76231b2959487f4ef1746df283/gcc/gcc.cc#L4505-L4506

So the root problem is the first red-text block in the image above.  Once that `-B` is in there, `gcc` will automatically add the offending `-isystem` flags due to the `specs` file.

So it's just that one extra `-B` that's causing all the trouble.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225846
base-commit: 40227f0b1df1cdc1c6fdc036d713336fc450b1a5
