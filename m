From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Sat, 15 Oct 2022 21:06:56 +0000
Message-ID: <194208.c1279832274@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1279832274
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to see the [RFC 121 PRs](https://github.com/NixOS/rfcs/pull/121) merged:
- [Update nixos options from opengl to hardware.drivers](https://github.com/NixOS/nixpkgs/pull/158079)
- [Update `addOpenGLRunpath` -> `addHardwareRunpath`](https://github.com/NixOS/nixpkgs/pull/196174)

The reason why these should be release blockers, is that we would like a longer transition period where the existing `/run/opengl-driver/` and new `/run/current-system/drivers` paradigms both exist. So that when the old `opengl-driver` gets dropped it, users will be less likely to have issues around `/run/current-system/drivers` not existing.

In other words, people upgrading from `22.05` to `22.11` to `23.05` won't incur any breakages.
