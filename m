From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Fri, 04 Sep 2020 13:08:27 +0000
Message-ID: <97051.c687133750@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687133750
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be clear, it does not depend on **dynamic** libsystemd. I'm not sure why they link stuff this way ATM: [https://github.com/systemd/systemd/blob/v246/src/udev/meson.build#L145](https://github.com/systemd/systemd/blob/v246/src/udev/meson.build?rgh-link-date=2020-09-04T08%3A02%3A09Z#L145)

It seems that libudev was built with a static libsystemd before anyway so this is not big regression size wise. And I still think it should be possible to bring back this libudev in the systemd package by putting a symlink in the package from "$lib/lib/libudev.*" to libudev. Or is the issue that cryptsetup depends on libudev and the other way around?
