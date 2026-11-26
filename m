From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3fs-fuse: init
Date: Thu, 26 Nov 2026 01:06:35 +0000
Message-ID: <194034.c7179440961@nixpkgs.nixlore.dev>
In-Reply-To: <194034@nixpkgs.nixlore.dev>
References: <194034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194034#issuecomment-7179440961
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Normal stop leaves `Result=exit-code` with status 8; please fix shutdown without accepting all libfuse loop failures as success via `SuccessExitStatus = 8`.
- `ExecStopPost` uses a nonexistent `fusermount`; fix or remove that fallback cleanup (normal stop already unmounts in the VM test).
- VM checks against local S3 pass for mounting, writing, immutable mount-point protection and restarting.
