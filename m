From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: add ip_conntrack to kernel modules
Date: Mon, 26 Oct 2020 08:47:59 +0000
Message-ID: <98743.c716403294@nixpkgs.nixlore.dev>
In-Reply-To: <98743@nixpkgs.nixlore.dev>
References: <98743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98743#issuecomment-716403294
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @DavHau, thanks for the pr.

I dug into this issue a little as well, and I'm not actually sure if this ends up being the right approach though.
K3s / Kubernetes has code to try and load needed kernel modules, but I realized that I missed adding modprobe as a runtime dependency. After #101744, k3s and kube-proxy manage to modprobe some kernel modules on their own.

That being said, I don't think they actually load ip_conntrack, so maybe this is still needed? They do load nf_conntrack, and as far as I can tell things work in my minimal testing.

Is there a specific setup I should be trying where adding in ip_conntrack fixes something? Does #101744 help with it, or do we need this too?
