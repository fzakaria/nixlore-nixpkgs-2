From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: fix cross-compilation
Date: Sat, 28 Nov 2020 16:47:57 +0000
Message-ID: <104775.c735254735@nixpkgs.nixlore.dev>
In-Reply-To: <104775@nixpkgs.nixlore.dev>
References: <104775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104775#issuecomment-735254735
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben 
I think we should make a patch that's something like
```makefile
ifneq TARGETSYSTEM HOSTSYSTEM
TOOL_PREFIX ?= TARGETSYSTEM
else
TOOL_PREFIX ?=
endif

C_COMPILER ?= $(TOOL_PREFIX)gcc
CXX_COMPILER ?= $(TOOL_PREFIX)g++
LIBRARIAN ?= $(TOOL_PREFIX)ar # problematic line
```
But even that I suspect will not be enough, as the will need to distinguish between the tools used at runtime, and the tools used at build time, if, for example, they want to build libchicken in one go.

How slow is this build? A related good thing we can do is always build `libchicken` separately. This means moving bootstrapping logic from their build system to ours, which is good.
