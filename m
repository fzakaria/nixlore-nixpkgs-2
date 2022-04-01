From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] tree-wide: fix unused installCheckPhase's (or be explicit about disabling them)
Date: Fri, 01 Apr 2022 21:21:59 +0000
Message-ID: <166730.rc840926824@nixpkgs.nixlore.dev>
In-Reply-To: <166730.rc840901749@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev> <166730.rc840901749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730#discussion_r840926824
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/14/lldb/default.nix b/pkgs/development/compilers/llvm/14/lldb/default.nix
> @@ -141,5 +144,6 @@ stdenv.mkDerivation (rec {
>  
>    meta = llvm_meta // {
>      description = "man pages for LLDB ${version}";
> +    broken = true; # TODO: sort out python installation

Thanks for helping sort this out!

Hmm, actually yeah maybe that's the way to go.  At least in terms of impact on closure, I don't think there are (m)any users of lldb.lib so dropping that shouldn't have impact there.  Not sure if there are other reasons to motivate it (as a user, not having libraries in my profile is kinda nice but shrug).

I hacked together some exploratory commits that seem to fix things, but I don't have enough time to sit down and vet them (and apologies for slightly messy commit history): https://github.com/dtzWill/nixpkgs/commits/experimental/lldb14-py .

One fix we probably want is: f3b1fa8d90c16f4e80d56dae01c2ba1c6a0d07bc to fix the installCheck :).

https://github.com/dtzWill/nixpkgs/commit/4d722e421de2816fd75ec6d5090200ea29b722b2 seems to fix the installation (won't apply and commit message might not make sense as-is because I previously added more to our lldb `gnu-install-dirs.patch`, but it's trivial to resolve that if we like it).

Actually, I'll just do that now in case it helps.  Sorry I'll see if I can revisit this soon but might not for a few days or more.

Here's just those two commits, which seems to fix LLDB14.  The patch is somewhat inspired by one of the fixes from LLDB13 we dropped-- that fix still applies but causes python to be installed to /both/ outputs somehow! (identical files, not symlinked).  Anyway here it is: https://github.com/dtzWill/nixpkgs/tree/fix/lldb-py . Presumably same works for the git variant, but I haven't check.
