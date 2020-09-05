From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 07:28:44 +0000
Message-ID: <97051.c687566003@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687566003
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that splitting a `libudev` derivation from the `udev+systemd` derivation solves problems that splitting a `libudev+udev` derivation from the `systemd` derivation does not. The former split means the closure has two compatible versions of `libudev.so.1` (and we can replace one with a symlink to the other), but the latter split means the closure has two *incompatible* versions of `libsystemd-shared-246.so`.
