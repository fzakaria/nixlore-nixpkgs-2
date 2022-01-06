From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Singularity install (non-nixOS) fails to run example container
Date: Thu, 06 Jan 2022 05:18:39 +0000
Message-ID: <151916.c1006292530@nixpkgs.nixlore.dev>
In-Reply-To: <151916@nixpkgs.nixlore.dev>
References: <151916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151916#issuecomment-1006292530
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suid error is expected as it's not possible to have suid binaries in the nix store. We patch around this in the NixOS singularity module using some wrappers, on other systems there's not much we can do. `singularity-tools` *does* work on other systems (without root) as it uses a VM to build the image.

I don't think the nix-user-chroot will change anything.
