From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd: build libudev.so "separately"
Date: Thu, 03 Sep 2020 22:07:15 +0000
Message-ID: <97051.c686788576@nixpkgs.nixlore.dev>
In-Reply-To: <97051@nixpkgs.nixlore.dev>
References: <97051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97051#issuecomment-686788576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note to self: libudev.so build is more tied to systemd than I expected (did I glimpse that it links statically against libsystemd?), so an approach like this might be more maintainable than really trying it to separate from our systemd expression.  Of course, without too much work we could additionally reduce the build-time closure (partially) and build time (try instructing `ninja` to build just specific targets).
