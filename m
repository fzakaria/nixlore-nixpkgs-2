From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libbpf: make libbpf_1 the default libbpf
Date: Sun, 06 Nov 2022 09:26:16 +0000
Message-ID: <199830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199830
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

There is absolutely no hurry, but now systemd uses libbpf_1 in staging it's probably a good time to change the default libbpf, so most systems can get rid of libbpf_0 if they still needed it.

Opening as draft until the below points are addressed. I assume it's probably better to wait for the 2022.11 branching as well.

- [x] This PR builds on top of #189078 and will be rebased once that is merged; that PR is also ready. The only commit here is the top commit; github still cannot handle cascading PRs...
- [x] This PR should not be merged before #199618 gets back into master; that shouldn't be too long.
- [x] knot does not build with libbpf_1, because of libxdp -- @vcunat , does libxdp need an upgrade or something? I made it use libbpf_0, but since there's been an upstream release that should be compatible that should be fixable.
- [ ] suricata will require an upgrade to 7.0.0 to build with libbpf_1, I've made it use libbpf_0 for now. (They released 7.0.0-beta with libbpf1 compatibility last week, so shouldn't be long)
- [x] I've built the following packages with libbpf_1 successfully: slurm, dpdk, odp-dpdk, xdp-tools, p4c. I didn't test, but the breakages with libbpf1 are rather obvious, so if it builds I think it should work -- I'll prod maintainers when we're about to merge this.
- [x] The following packages already were using libbpf_1 and the explicit parameter got removed: tracee, bcc/bpftrace (through #189078), systemd (through #199618), pahole
- [x] I didn't see any other package using libbpf.

(As a side note, on fedora, at least iproute2 and qemu use libbpf -- perhaps some option we might want to turn on at some point in the future. iproute2 uses it for xdp programs manipulations, qemu uses it for its [eBPF RSS loader](https://www.qemu.org/docs/master/devel/ebpf_rss.html) which apparently is something to load-balance incoming packets on predefined cpus. Both are apparently compatible with either libbpf 0.8 or 1.0, but I'll look into it later if we want to.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/199830
base-commit: ec95db3812542db391f6b8b60b724159f921a1fe
