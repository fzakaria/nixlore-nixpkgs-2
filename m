From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bcc: 0.24.0 -> 0.25.0; bpftrace: 0.15.0 -> 0.16.0
Date: Sat, 05 Nov 2022 01:43:42 +0000
Message-ID: <189078.c1304371621@nixpkgs.nixlore.dev>
In-Reply-To: <189078@nixpkgs.nixlore.dev>
References: <189078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189078#issuecomment-1304371621
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got oci-seccomp-bpf-hook updated with the unreleased gobpf, and they released a new version with that -- updating it in nixpkgs at least builds but I have no way of checking. @saschagrunert could you give it a spin? afaik the update could be done separately as unlike bpftrace the newer oci-seccomp-bpf-hook should work with bcc 0.24; happy to split the PR if that helps but it'll need checking with new bcc anyway...

Note I also moved it away from linuxPackages -- it doesn't depend on kernel (I assume that's a leftover from when bcc used to); I've added an inherit like bcc/bpftrace for backwards compatibility. I don't really care about this so happy to drop that commit if someone has strong feelings either way.

With this I see no problem with bcc 0.25, so I've removed the draft.
