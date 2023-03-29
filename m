From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: `exec: "k3s-server": cannot run executable found relative to current directory` with k3s_1_26
Date: Wed, 29 Mar 2023 17:16:25 +0000
Message-ID: <223766.c1488999492@nixpkgs.nixlore.dev>
In-Reply-To: <223766@nixpkgs.nixlore.dev>
References: <223766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223766#issuecomment-1488999492
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could not reproduce this issue.
- Needs more information.
- Simplify your configuration.
- Bisect.
- Run same configuration in a new host.
- ~~Clean-up past state:~~ (nevermind this)
  * backup first (will lose data).
  * As root:
    * systemctl stop k3s
    * umount kubelet
      - KUBELET_PATH=$(mount | grep kubelet | cut -d' ' -f3); \
        ${KUBELET_PATH:+umount $KUBELET_PATH}; sleep 1
    * delete k3s data
      - rm -rf /etc/rancher/{k3s,node}; \
        rm -rf /var/lib/rancher/k3s/; \
        rm -rf /var/lib/kubelet
