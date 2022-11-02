From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Wed, 02 Nov 2022 14:14:53 +0000
Message-ID: <198991.c1300497528@nixpkgs.nixlore.dev>
In-Reply-To: <198991@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#issuecomment-1300497528
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @jlesquembre 

Firstly let me say that I really really appreciate the work you've done here to get rootless containerd working on nixos. There were some discussions a couple months ago but they never got anywhere due to people being busy.

---

I am strongly against calling this setting `nerdctl` since it's not `nerdctl` specific and should work fine with `ctr` or any other containerd cli. The main thing tying this to `nerdctl` is just the positioning of the "easy way" helper script
https://github.com/containerd/containerd/blob/main/docs/rootless.md#easy-way
I can ask if that is ready to just be moved/copied to the containerd repo since IMO it belongs there.

The other thing is this significantly increases the `nerdctl` closure size
```
# new
λ nix path-info -Sh $(nix-build -A nerdctl)
/nix/store/dfzilsjrcx45653gfzidz3m0ijisv0i4-nerdctl-1.0.0	 503.2M

# original
λ nix path-info -Sh $(nix-build -A nerdctl)
/nix/store/3d005nxjjqa9m947i845bg0f7bh3wgxy-nerdctl-1.0.0	 169.9M
```

It also means that the nerdctl package would need to stay marked as linux only in platforms (without optional install stuff) even though nerdctl can now be built for many operating systems

This current setup also forces you to use rootful containerd **and** rootless containerd unlike the docker implementation that can have either or

The test is nice but we should probably test both rootful and rootless containerd

I think it would be best to have buildkit separate to this since buildkit can also be used with docker and buildkit may not be necessary if you're just running rootless containers and not doing any builds.

---

rather than just complaining :sweat_smile: I've made some changes on a branch:
https://github.com/06kellyjac/nixpkgs/commits/nixos/containerd

I need to think a bit about the buildkit module(s) part though so it's not fully working
