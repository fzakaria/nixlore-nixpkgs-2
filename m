From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F6_?= =?utf-8?q?=E2=86=92_cudatoolkit=5F11=5F5?=
Date: Wed, 30 Mar 2022 07:42:18 +0000
Message-ID: <166359.c1082737458@nixpkgs.nixlore.dev>
In-Reply-To: <166359@nixpkgs.nixlore.dev>
References: <166359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166359#issuecomment-1082737458
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The cudnn_8_1_cudatoolkit_11 failure is expected
> https://github.com/NixOS/nixpkgs/pull/166359#issuecomment-1082669708

I'd suggest an alternative convention that "default" attributes (e.g. the "default build of cuda-8.1", where "default" refers to pinning just the major version of cudatoolkit, without the minor) shouldn't break. We can override `cudnn_8_1_cudatoolkit_11` to use the non-default `cudatoolkit_11_5` (or `_4`): this would not affect the users of `cudnn_8_3_cudatoolkit_11` (they'd only have to pull in the latest cuda, which we mark as `cudatoolkit_11`), but would unbreak the users of cudnn=8.1

(I'm posting here because it's not a well-formed suggestion fit for a separate issue and be cause we have the context right here)
