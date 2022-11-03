From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containerd: Add nerdctl rootless support
Date: Thu, 03 Nov 2022 09:22:22 +0000
Message-ID: <198991.c1301829630@nixpkgs.nixlore.dev>
In-Reply-To: <198991@nixpkgs.nixlore.dev>
References: <198991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198991#issuecomment-1301829630
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nerdctl works totally fine with rootful containerd via sudo or as root. It can also work just fine with rootless containerd if you set it up "the hard way" yourself. But yes it would be best to provide a rootless module.

As for other platforms, I was under the assumption that you could do some remote socket stuff like with docker but I guess not
https://github.com/containerd/nerdctl/blob/master/docs/faq.md#mac--windows
Although they don't explain here how the freebsd copy of nerdctl works
(I noticed in this FAQ we will need to drop or replace the `[plugins."io.containerd.grpc.v1.cri"]` part [here](https://github.com/containerd/nerdctl/blob/master/docs/faq.md#nerdctl-ignores-pluginsiocontainerdgrpcv1cri-config))

I think it's fine for rootless containerd to turn on and configure buildkit by default and people can opt-out if they don't want it

As for approach I think we can continue discussing here until the buildkit part is done. Then I'll open a PR and we can do some tweaking before merging
