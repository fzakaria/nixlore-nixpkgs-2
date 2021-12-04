From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bpf update: bcc remove linux kernel dep + devendor libbpf again, bpftrace 0.13.0 -> 0.14.0 + remove kernel dep, pahole 1.20 -> 1.22 + remove submodule, libbpf revert 0.6.0 -> 0.5.0 (unusable)
Date: Sat, 04 Dec 2021 09:03:34 +0000
Message-ID: <148535.c985994913@nixpkgs.nixlore.dev>
In-Reply-To: <148535@nixpkgs.nixlore.dev>
References: <148535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148535#issuecomment-985994913
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(weird, I got mails but I see nothing on the web interface... I see your
other comments though..)

Jörg Thalheim wrote on Sat, Dec 04, 2021 at 12:45:04AM -0800:
> I had to remove the non-vendored version here because libbpf no longer
> build at some point:
> https://github.com/NixOS/nixpkgs/pull/139867#issue-1010741315 

Yes, I hate noticed -- that breakage wasn't bcc's but libbpf as I tried
to explain in the comment, basically libbpf 0.6.0 ships a btf.h that is
just totally unusable, and would have broken just about any project
using libbpf's btf code.

.... and !#@#@!, I had forgotten updating the checksum, so was just
rebuilding bcc with embedded libbpf :|

There seem to also be another problem, I'll look into it; but other
distros such as debian are also not using vendored libbpf so I think we
should encourage that way forward if it works.


> How can we ensure we don't have to switch back and forth between
> vendoring and non-vendored version?

Well, for the breakage that always comes back (incompatibility between
libbpf btf.h and linux header's), I've suggested shipping libbpf's
uapi/linux/btf.h instead of kernel header's -- but I'm not sure how to
do that.
Some extra tests when libbpf is upgraded might help?
