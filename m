From: "justinas" <justinas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teleport: 11.3.4 -> 12.0.2, reintroduce teleport_11
Date: Thu, 23 Feb 2023 16:28:25 +0000
Message-ID: <217852.rc1115948444@nixpkgs.nixlore.dev>
In-Reply-To: <217852.rc1115795497@nixpkgs.nixlore.dev>
References: <217852@nixpkgs.nixlore.dev> <217852.rc1115795497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217852#discussion_r1115948444
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -105,7 +105,7 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The EC2 image module previously detected and automatically mounted ext3-formatted instance store devices and partitions in stage-1 (initramfs), storing `/tmp` on the first discovered device. This behaviour, which only catered to very specific use cases and could not be disabled, has been removed. Users relying on this should provide their own implementation, and probably use ext4 and perform the mount in stage-2.
>  
> -- `teleport` has been upgraded to major version 11. Please see upstream [upgrade instructions](https://goteleport.com/docs/setup/operations/upgrading/) and [release notes](https://goteleport.com/docs/changelog/#1100).
> +- `teleport` has been upgraded from major version 10 to major version 12. Please see upstream [upgrade instructions](https://goteleport.com/docs/setup/operations/upgrading/) and release notes for versions [11](https://goteleport.com/docs/changelog/#1100) and [12](https://goteleport.com/docs/changelog/#1201). Note that Teleport does not officially support upgrades across more than one major version. It is recommended to first upgrade to an intermediate 11.x version using an overlay before upgrading to version 12.

> exposing `teleport_11` would be nice.

Will try to add multiple versions. Couple of questions:
* Do we add back `teleport_10` as well? Teleport supports latest + 2 previous major versions (10, 11, 12 currently). However, for people going from 22.11 to 23.05, upgrade to Teleport 11 should be safe (although one still has to respect the upstream upgrade instructions), so I'm not sure whether it's worth keeping 10.
* Do we update `nixosTests.teleport` to test each major version?
