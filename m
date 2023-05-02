From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deploying nixos-unstable from 9a6aabc4 -> 937a9d1e breaks GLIBC on activation, requiring reboot
Date: Tue, 02 May 2023 19:53:23 +0000
Message-ID: <228899.c1532061583@nixpkgs.nixlore.dev>
In-Reply-To: <228899@nixpkgs.nixlore.dev>
References: <228899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228899#issuecomment-1532061583
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scudo_minimal does not depend on libstdc++, and the only difference with the non minimal version is that it does not include some sanitizers if I understand correctly, https://github.com/llvm/llvm-project/blob/release/15.x/compiler-rt/lib/scudo/CMakeLists.txt#L54-L57
