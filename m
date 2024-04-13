From: "nealfennimore" <nealfennimore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Sat, 13 Apr 2024 19:25:30 +0000
Message-ID: <230623.c2053737843@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2053737843
X-GitHub-Login: nealfennimore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm assuming due to the need for `sudo` while creating a new user and setting up permissions, the commands in your comment are not present in the `postInstall` phase?

Those commands are just to get it working to iterate on in case anyone wants to do more work on this.

Ownership will probably come in when it's made into a service (see [clamav](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/nixos/modules/services/security/clamav.nix#L75-L83) for an example), as I do not believe the build generation has access to the other users/groups other than `nixbld` (at least it errored out when I tried to modify).
