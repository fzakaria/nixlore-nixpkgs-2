From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: fetch submodules in parallel
Date: Thu, 06 Jul 2023 08:05:05 +0000
Message-ID: <238733.c1623181478@nixpkgs.nixlore.dev>
In-Reply-To: <238733@nixpkgs.nixlore.dev>
References: <238733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238733#issuecomment-1623181478
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be related to the use of `update = none` in the related submodules (https://github.com/gtk-rs/gtk-rs-core/blob/ed3457ebed5ef863ea40ad3d5f94eb0e87330b3a/.gitmodules#L4), which was ignored before but now followed by the `git submodule update` command

If this new behavior after this PR is considered "correct behavior", I'm fine with just updating the hashes in gst-plugins-rs since it's unlikely many other packages are affected (if any)

It'll just make backports more annoying since this change isn't (and shouldn't be) on 23.05 and so the hahses will always differ for the same gst-plugins-rs version between `master` and `release-23.05`
