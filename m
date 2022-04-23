From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package wg-add.sh script
Date: Sat, 23 Apr 2022 20:35:23 +0000
Message-ID: <116679.c1107645025@nixpkgs.nixlore.dev>
In-Reply-To: <116679@nixpkgs.nixlore.dev>
References: <116679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116679#issuecomment-1107645025
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream k3s is updating to the native flannel wireguard backend (https://github.com/k3s-io/k3s/pull/5391)
There hasn't been a release with it yet, but it's been backported to all the supported release branches, and seems like it should be released pretty soon.

This new native flannel wireguard backend doesn't require the `wg-add.sh` script, and from my testing will just work with the current packaging.

At this point, my preference is for us to not package wg-add.sh for nixpkgs (since it'll be deprecated and in general worse starting with the next k3s release), and to mark this issue as resolved after we update to one of the upcoming k3s releases that have `--flannel-backend=wireguard-native`.
