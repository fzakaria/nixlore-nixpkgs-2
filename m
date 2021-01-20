From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 3.4.0 -> 4.0.0
Date: Wed, 20 Jan 2021 12:31:54 +0000
Message-ID: <106176.c763575480@nixpkgs.nixlore.dev>
In-Reply-To: <106176@nixpkgs.nixlore.dev>
References: <106176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106176#issuecomment-763575480
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Yeah I'm open to it.~ edit: added

https://github.com/rancher/k3d/blob/main/version/version.go#L37-L38

I've been thinking for a while now I don't think it actually does anything :thinking: 

`k3d version` grabs it as is:
https://github.com/rancher/k3d/blob/608f24a6e3d43e596416db046cb24df20da65405/cmd/root.go#L176-L179

But the get version function fetches the latest version anyway if the arg is set to `true`
https://github.com/rancher/k3d/blob/main/version/version.go#L63-L74

These lines set the latest argument to `false` but they seem to be lines specifically designed to let you set an exact image so you'd think you'd be setting the k3s version yourself :thinking: :thinking: :thinking: :thinking: :thinking: 
https://github.com/rancher/k3d/blob/7b8506b1d90d6cf7c9337a71b1a0c7a1a216834f/cmd/cluster/clusterCreate.go#L185
https://github.com/rancher/k3d/blob/5092a90d56fb2fa1df3c42dc49aa7977d4968fab/cmd/node/nodeCreate.go#L69

The default "simple" config seems to use `true`
https://github.com/rancher/k3d/blob/683a92792eb30ab174e806baffcf0bc3364c4f80/pkg/config/transform.go#L46-L56

---

I feel like k3d should just use latest less a flag or envvar is set to a specific version. Or if a full docker image is specified by a flag or envvar use that instead. :man_shrugging:
