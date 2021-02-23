From: "imw" <imw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s doesn't work with unified cgroups and the docker runtime
Date: Tue, 23 Feb 2021 11:08:20 +0000
Message-ID: <111835.c784121841@nixpkgs.nixlore.dev>
In-Reply-To: <111835@nixpkgs.nixlore.dev>
References: <111835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111835#issuecomment-784121841
X-GitHub-Login: imw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have observed that unified cgroups also breaks Kubernetes-in-Docker for node images prior to 1.19.  The observed behavior is that the kubelet fails to start, with the message:`failed to run Kubelet: mountpoint for  not found`

Also able to work around with `systemd.enableUnifiedCgroupHierarchy = false;`
