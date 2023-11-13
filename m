From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apptainer is missing the /var/lib/apptainer/mnt/session directory
Date: Mon, 13 Nov 2023 17:04:15 +0000
Message-ID: <250581.c1808595529@nixpkgs.nixlore.dev>
In-Reply-To: <250581@nixpkgs.nixlore.dev>
References: <250581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250581#issuecomment-1808595529
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nobodyinperson If you have time, please help me test the PR #250949. It should fundamentally solve this issue. If applied, you no longer need the NixOS module or `sudo mkdir -p /var/lib/{apptainer,singularity}/mnt/session` just to run images.

It specifies the LOCALSTATEDIR as `$out/var/lib/{apptainer,singularity}/mnt/session`, making both Apptainer and Sylabs SingularityCE works without `/var/lib/{apptainer,singularity}/mnt/session`.

(The image running still depends on `/etc/resolv.conf` and `/etc/hosts` to run images, which might be the final obstacle to build images as a package without invoking a virtual machine. Other than that, it should not be an issue for most users, as `/etc/{resolv.conf,hosts}` are available on most of the UNIX/UNIX-like systems.)
