From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Mon, 09 Sep 2024 13:05:35 +0000
Message-ID: <255783.c2338075525@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-2338075525
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [local-path-provisioner v0.0.29 release](https://github.com/rancher/local-path-provisioner/releases/tag/v0.0.29), one 'workaround' for this issue is:

> kubectl -n kube-system set image deployment/local-path-provisioner local-path-provisioner=rancher/local-path-provisioner:v0.0.29

(Maybe some other method of updating the image is necessary, but point is that this is the container image that needs to be updated. And then it's important to check for regressions of the container image used for local-path-provisioner.)

Expected to be fixed at:
https://github.com/k3s-io/k3s/releases/tag/v1.31.2%2Bk3s1
