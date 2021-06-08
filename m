From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calico: init at 3.19.1
Date: Tue, 08 Jun 2021 08:55:01 +0000
Message-ID: <125661.c856588976@nixpkgs.nixlore.dev>
In-Reply-To: <125661@nixpkgs.nixlore.dev>
References: <125661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125661#issuecomment-856588976
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been gradually running through calico the hard way & I spotted the install phase grabbing `calico` and `calico-ipam` from their GH releases: https://docs.projectcalico.org/getting-started/kubernetes/hardway/install-cni-plugin#install-the-plugin

`calico` and `calico-ipam` are the same binary just with different names so I've just added a symlink to save space

```
root@f75697cb9892:/# sha256sum calico-amd64
5480032e627a65eeb7917da39e339da758fb4a406eb55870a0363d1fb8475149  calico-amd64
root@f75697cb9892:/# sha256sum calico-ipam-amd64
5480032e627a65eeb7917da39e339da758fb4a406eb55870a0363d1fb8475149  calico-ipam-amd64
```

---

I've not needed calicoctl just yet but it seems quite relevant to operations at the very least

---

The WIP commit just copies the flannel modules and makes some minor tweaks based on what I've come across in the docs, still no where near completion.

---

Other TODOs or notes:

The network module probably needs to be swapped to `calico-felix` https://docs.projectcalico.org/getting-started/bare-metal/installation/binary-mgr

I need to read up a bit more on the differences

There is also typha for scaling out the datastore to the felix instances that I need to look into a lot more
https://github.com/projectcalico/typha
