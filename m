From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add in a missing check dep
Date: Mon, 06 Mar 2023 07:41:49 +0000
Message-ID: <218865.r1325645572@nixpkgs.nixlore.dev>
In-Reply-To: <218865@nixpkgs.nixlore.dev>
References: <218865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218865#pullrequestreview-1325645572
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Apologies for the delay.

---

> I did not include the sysctl nativeCheckInputs change from that commit, as it looks like it was included by mistake and was supposed to be in [c7231c0](https://github.com/NixOS/nixpkgs/commit/c7231c0b6d8e8a5dc622844780f3ed6f37b06692) ("llvmPackages_15.llvm: run the tests on macOS").

> I've also included the doCheck default from that commit (without the change to run on non-Linux), as [6d0c876](https://github.com/NixOS/nixpkgs/commit/6d0c87602fe3281571f0bfaf1fe53822026d1da1) just set it to true.

Ah, thanks for untangling that; I definitely bungled the commits in that PR a bit.

---

This looks good!

Just to confirm: are these changes intentionally not backported to `llvmPackages_5`? I haven't tried running the test suite to verify but [a quick peek](https://github.com/llvm/llvm-project/blob/c8574de3a93500aba613856189516ad3c2ffac8f/llvm/utils/lit/lit/util.py#L352) suggests that the dep was present in `lit` even then.

Reviewed-by: rrbutani <rrbutani@users.noreply.github.com>
