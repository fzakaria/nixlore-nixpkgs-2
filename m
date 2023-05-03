From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add support for EPBF process monitor
Date: Wed, 03 May 2023 12:16:50 +0000
Message-ID: <229627.c1532923924@nixpkgs.nixlore.dev>
In-Reply-To: <229627@nixpkgs.nixlore.dev>
References: <229627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229627#issuecomment-1532923924
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny looks good, I did some build tests last night, can you add a conditional for kernel version to be at least 5.10?

`opensnitch-ebpf = if lib.versionAtLeast kernel.version "5.10” then callPackage ../os-specific/linux/opensnitch-ebpf { } else null; `

I don’t think a path flag being added In the upstream source is a hard requirement for this PR, since the file can still be linked by `environment.etc`

Also the version should be `version = "1.5.2-${kernel.version}"; ` I had renamed it during some testing and forgot to change it back.
