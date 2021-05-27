From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: preload jemalloc
Date: Thu, 27 May 2021 09:18:38 +0000
Message-ID: <124566.c849478034@nixpkgs.nixlore.dev>
In-Reply-To: <124566@nixpkgs.nixlore.dev>
References: <124566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124566#issuecomment-849478034
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will this still work after #124416?

It should. jemalloc doesn't do Python specific code (AFAIK) but rather hooks into the general memory management (done by libc?). It is also common to use it when used on optimized Python interpreters. You can inspect the upstream synapse Dockerfile and go down the path to the base image. It seems to be working fine for them.
