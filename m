From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/ceph: Add MDS/CephFS test scenario
Date: Tue, 02 Nov 2021 08:03:56 +0000
Message-ID: <135073.c957183118@nixpkgs.nixlore.dev>
In-Reply-To: <135073@nixpkgs.nixlore.dev>
References: <135073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135073#issuecomment-957183118
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry this took me a long while to get back to -- life has been busy. :) 

Please take a look at the final commit on my branch for the gist of my propsed changes (sorry, I couldn't help a slight refactor before that, but I think this shows the essence)

https://github.com/srhb/nixpkgs/commit/779441625f4f16898888eaa26f01f2c5474488b3

Aside from ensuring the mounts for the osds come back up, I also noticed that the crash left the mds keyring empty. A sync appears(!) to fix that. This may be the explanation for the odd mds crashes you were seeing.

I've tried to make the health check after the reboot much better as well.
