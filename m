From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 21 Apr 2022 01:51:33 +0000
Message-ID: <158486.c1104625642@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1104625642
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge IIUC, The `--fakeroot` functionality, which relies on the user namespace and the suid-ed `newuidmap` and `newgidmap` from the package `shadow`, is still not implemented in the current NixOS module. To implement that in the NixOS module, we can feed the rebuilded singularity packages with suided newwidmap and newgidmap executable path.

By saying the plain-built singularity, I means by building and running one of the singularity packages provided by this PR, without the NixOS module.

As for non-NixOS users who want suid execution and `--fakeroot` functionality, we could probably provide build attributes for users to specify the suid-ed starter (for suid execution) or new(u|g)idmap (for `--fakeroot`) executable paths. (Oh I wish [RFC 78](https://github.com/NixOS/rfcs/pull/78) could bring the declarative modules to non-NixOS distros!)
