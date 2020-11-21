From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: Shrink closure by disabling zfs by default
Date: Sat, 21 Nov 2020 16:36:20 +0000
Message-ID: <104490.c731602421@nixpkgs.nixlore.dev>
In-Reply-To: <104490@nixpkgs.nixlore.dev>
References: <104490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104490#issuecomment-731602421
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use this feature at mayflower, and I also use it for my personal stuff. I'd definitely appreciate it it remained enabled by default (though it wouldn't kill me if it didn't ;) )

That said, this could (and should!) probably be a runtime thing: meson only [seems to use](https://gitlab.com/libvirt/libvirt/-/blob/master/meson.build#L1980-2000) the `zfs` and `zpool` executables, which should generally be obtained from the booted system and _not_ a "hard-coded" version, so that the tools match the kernel module version. This would simultaneously eliminate the path dependency, reducing the closure size, and make it more reliable by matching zfs's expectations more closely.
