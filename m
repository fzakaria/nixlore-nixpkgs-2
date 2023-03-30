From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tracy: fix build on macos (fixes #223469)
Date: Thu, 30 Mar 2023 13:42:50 +0000
Message-ID: <223835.c1490329428@nixpkgs.nixlore.dev>
In-Reply-To: <223835@nixpkgs.nixlore.dev>
References: <223835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223835#issuecomment-1490329428
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `UniformTypeIdentifiers` is not available on macOS 10.12. Is there a way to build the package without this framework on `x86_64-darwin`?

So on macOS 10.12 the framework is not required: https://github.com/wolfpld/tracy/blob/33a640f848c77c6297b0f04dc6567d59eaed321b/nfd/nfd_cocoa.m#L12-L29

Can we somehow only add this framework for SDKs < 11.0? Should I just assert on the architecture of darwin?
