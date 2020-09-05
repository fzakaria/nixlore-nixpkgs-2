From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Sat, 05 Sep 2020 06:59:59 +0000
Message-ID: <97051.c687563095@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-687563095
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You meant `libudev = systemd` alias, I expect. I assume `udev` attribute users won't be satisfied by just `libudev`.

IMHO, this PR should provide the `udev` attribute, so it's not an alias anymore.

`libudev.so` and friends could be in the `udev.lib` output, the `.pc` file in the `udev.dev` output - Simply introducing `libudev` next to the already existing `udev` and `systemd` attributes will only cause more confusion.

Once that has proven to work, we could see how we can build systemd without udev (and instead pipe in our `udev` attribute, or replace the one built there with symlinks)
