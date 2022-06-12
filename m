From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.23.6+k3s1 -> 1.24.1+k3s1
Date: Sun, 12 Jun 2022 08:11:34 +0000
Message-ID: <177364.c1153098627@nixpkgs.nixlore.dev>
In-Reply-To: <177364@nixpkgs.nixlore.dev>
References: <177364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177364#issuecomment-1153098627
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one indeed, as the bot says, fails one of the two k3s tests:

```
$ nix-build -A nixosTests.k3s-single-node-docker
....
machine # [   52.605921] k3s[1033]: time="2022-06-12T08:00:07Z" level=info msg="Waiting to retrieve agent configuration; server is not ready: --docker is no longer supported; to continue using docker, install cri-dockerd and set --container-runtime-endpoint"

Exception: command `k3s kubectl wait --for 'condition=Ready' pod/test` failed (exit code 1)
```

"--docker is no longer supported" seems like a nice clear obvious message at least. The [upstream k8s release notes](https://github.com/kubernetes/kubernetes/blob/867b5cc31b376c9f5d04cf9278112368b0337104/CHANGELOG/CHANGELOG-1.24.md#dockershim-removed-from-kubelet) call this one out.

Unfortunately, we've modeled that option in the nixos module, so we'll have to either remove that, or we'll have to package up cri-dockerd and have the flag enable that.

My vote is to deprecate the nixos module's docker option, and add a release note since it's a pretty notable change.

Originally, I added that option and the test because my k3s cluster used `--docker`, but I've since migrated to containerd only. I'm not sure how commonly used it is elsewhere, but I also don't think there's really much of a better option.
