From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] erlang: fix build
Date: Thu, 08 Dec 2022 12:46:03 +0000
Message-ID: <205129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205129
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building Erlang (at nixpkgs master) fails for `x86_64-linux` with:

`ln: failed to create symbolic link '/nix/store/f766s9cfzi89wf1wwly2qs1yjg592nmr-erlang-24.3.4.5/bin/escript': File exists`

![image](https://user-images.githubusercontent.com/5861043/206451708-43e5ef03-ff74-4303-961f-4a4590ee024b.png)

Logs: [erlang.log](https://github.com/NixOS/nixpkgs/files/10185555/erlang.log)

By removing: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/erlang/generic-builder.nix#L140-L142
Just works.

I lack context on why this line is there. So I'm just proposing this change to know what you guys think. (And to fix Erlang build for master.)

Thanks in advance for the review.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205129
base-commit: a0ba4fa973847f2c8a5632af834fcce66bf55cb0
