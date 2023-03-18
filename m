From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Sat, 18 Mar 2023 21:41:25 +0000
Message-ID: <221035.c1475002439@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1475002439
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to apply the `legacy470` patches to the other versions as well, if that version of the driver does not include a fix from nvidia's side then the patch should apply cleanly regardless of version. The reason it explicitly mentions `470xx` is because that is an actively supported branch that hasn't been patched by nvidia already.

Regarding the `objtool` errors there is no way to get rid of them, they get triggered by the precompiled binaries provided by nvidia and if `X86_KERNEL_IBT` is enabled the kernel build always runs the check.
