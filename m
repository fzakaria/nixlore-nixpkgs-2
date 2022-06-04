From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Sat, 04 Jun 2022 03:01:01 +0000
Message-ID: <176158.rc889450378@nixpkgs.nixlore.dev>
In-Reply-To: <176158.rc889398507@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev> <176158.rc889398507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#discussion_r889450378
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bpftrace/default.nix b/pkgs/os-specific/linux/bpftrace/default.nix
> @@ -36,10 +36,25 @@ stdenv.mkDerivation rec {
> [...]
> +    (fetchpatch {
> +      url = "https://github.com/iovisor/bpftrace/commit/77e524e6d276216ed6a6e1984cf204418db07c78.patch";
> +      sha256 = "sha256-p0+GaJvZb0aHzd/Q+xRnwO3i43gTAs1IzDbea3ZuAAk=";
> +    })
> +
> +    # "tools: Allow skipping examples"
> +    (fetchpatch {
> +      url = "https://github.com/iovisor/bpftrace/pull/2256.patch";

I think it's a bit more subtle than just "preferring patches".

I definitely agree with what's been said in the previous PR: an upstream patch is just easier to maintain. When I or someone does next upgrade we just need to remove the patch and not worry about other modifications to undo (even if in this case there's no real harm in leaving an extra chmod, it's still best not to add it in the first place)

If it's not merged upstream by the time we get it in nixpkgs though it's a lot more work: Next time I upgrade the package I'll have forgotten about this PR (yes, my memory is bad), so I'll need to go look up at either what introduced the fetchpatch or/and the upstream PR to check what is was about, if it was merged without modification or if I need to update something, etc.
As a fetch from PR url it also risks you updating your PR, which will change the hash and make bpftrace unbuildable in further rebuilds.

In this case the whole purpose of this patch is just to replace the `rm -rf $out/share/bpftrace/tools/doc` below which is already here -- just adding a comment it can likely be replaced next update by whatever switch the PR ends up adding is less work for everyone. But maybe I'm just lazy :)
