From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-blis: init at 2.2
Date: Sun, 12 Jul 2020 16:26:42 +0000
Message-ID: <92981.c657245003@nixpkgs.nixlore.dev>
In-Reply-To: <92981@nixpkgs.nixlore.dev>
References: <92981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92981#issuecomment-657245003
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI builds fail.

Hmpf. SIGILL (Illegal instruction) on x86_64. Either it's misdetecting the features of the VM's CPU, or the features supported by CPUID are not permitted by the VM. Unfortunately, blis does not offer the possibility to override the architecture with e.g. an environment variable. I'll think a bit about the fix. Perhaps something along the lines of:

https://github.com/flame/blis/pull/345/commits/e22ab9dd0057dfd3d7b7590f41e41bce6ffbeb14
