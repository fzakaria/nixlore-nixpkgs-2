From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: patch for uname to show the correct arch on arm macos
Date: Wed, 22 Dec 2021 05:46:35 +0000
Message-ID: <151484.c999303921@nixpkgs.nixlore.dev>
In-Reply-To: <151484@nixpkgs.nixlore.dev>
References: <151484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151484#issuecomment-999303921
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://stackoverflow.com/a/65779547 `sysctlbyname` should return the same thing as the `sysctl` binary, so coreutils without the patch should have worked correctly in that regard, the problem is that using `NXGetArchInfoFromCpuType` to convert it to a general cpu type doesn't always give you the machine type, it just gives the most general cpu type. I think `arm` isn't actually a cpu type like `i386` is, so it makes sense that `NXGetArchInfoFromCpuType` returns `arm64`. The currently supported architectures are:
| Name | Description |
| - | - |
| i386 | 32-bit intel |
| x86_64 | 64-bit intel |
| x86_64h | 64-bit intel (haswell) |
| arm64 | 64-bit arm |
| arm64e | 64-bit arm (Apple Silicon) |

This still doesn't explain why when running from nixpkgs the architecture isn't rosetta aware, but that might be a nixpkgs specific issue.
