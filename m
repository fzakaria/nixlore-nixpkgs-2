From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: enable debuginfod support
Date: Fri, 28 Apr 2023 08:40:51 +0000
Message-ID: <223240.c1527198145@nixpkgs.nixlore.dev>
In-Reply-To: <223240@nixpkgs.nixlore.dev>
References: <223240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223240#issuecomment-1527198145
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks the `gdb` build on `x86_64-darwin` (and `aarch64-darwin` assuming that worked before), as `elfutils` only supports `platforms.linux`. I have confirmed that manually disabling `gdb.enableDebuginfod` with an override fixes this problem, unfortunately people on darwin now have to manually do as i did and compile gdb from source.

It would be nice if we could only enable `enableDebuginfod` by default on platforms that actually support it.
