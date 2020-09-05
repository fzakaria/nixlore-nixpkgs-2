From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 09:48:23 +0000
Message-ID: <97051.c687581301@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687581301
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a 28MB closure size increase, yes. But it's probably fine to ship 20.09 even with that.

Splitting udev and systemd is something that probably takes more time than we have to properly fix it before the 20.09 release, and I don't think the current proposed approach improves matters from a maintainability factor. IMHO, we should just go with the closure size increase for now, work on a proper fix in unstable, and if the fix is not too invasive, it can probably be backported (but I think it does require quite some changes in many packages).
