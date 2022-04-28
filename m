From: "matshch" <matshch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nvidia: fix /dev/nvidia* devices minors
Date: Thu, 28 Apr 2022 09:39:15 +0000
Message-ID: <170695.c1111981231@nixpkgs.nixlore.dev>
In-Reply-To: <170695@nixpkgs.nixlore.dev>
References: <170695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170695#issuecomment-1111981231
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious why we grep for the major instead of hardcoding 195, since that should never change.

I guess this was copy-paste from grep for the major of `nvidia-uvm`, because it can in fact change (and `nvidia-modprobe` discovers it the same way). Will change `nvidia-frontend` to the constant.
