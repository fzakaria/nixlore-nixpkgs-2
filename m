From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: enable setting vm mem in buildImage
Date: Thu, 03 Mar 2022 22:03:51 +0000
Message-ID: <162673.c1058538663@nixpkgs.nixlore.dev>
In-Reply-To: <162673@nixpkgs.nixlore.dev>
References: <162673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162673#issuecomment-1058538663
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an aside @jbedo, would a native builder be a desirable PR? On linux systems where the user doesn't have access to kvm, it might make more sense to build the singularity image natively than to use a non-accelerated virtual machine.

This is tricky as elevated priviledges are needed to mount things. We bind mount things while building the image, and singularity also mounts things to pack the final image file. So we can't really do this without a vm.

An alternate more restricted builder might be possible, for instance producing an unpacked directory as an image rather than a packed file. Singularity does support this now.
