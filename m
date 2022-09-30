From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: add libbpf_1 for libbpf 1.0.1
Date: Fri, 30 Sep 2022 04:33:57 +0000
Message-ID: <193591.c1263091435@nixpkgs.nixlore.dev>
In-Reply-To: <193591@nixpkgs.nixlore.dev>
References: <193591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193591#issuecomment-1263091435
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You forgot suricata. I updated my comment around these deps: https://github.com/NixOS/nixpkgs/pull/187978#issuecomment-1227122103

Thanks for the reminder!
It looks like suricatta was fixed in https://github.com/OISF/suricata/pull/7884 upstream so it's just a matter of time as well; the slowest will probably be gobpf (for bcc 0.25) which has had https://github.com/iovisor/gobpf/pull/311 open for a while without much progress...

> closure size

Good point. I don't think most people will care but every byte counts -- let's switch the default when we switch libbpf for systemd.
The only package I'll want to switch to libbpf 1.x quickly is pahole (as its upgrade needs it) but that's only required to build the kernel and I'd assume most people won't need it... @saschagrunert seemed to want libbpf 1.x for kubernetes as well, so having it in as an option is still good progress.

Once this PR is merged I have pahole's update ready, and I'll update my bcc/bpftrace PR as well.
