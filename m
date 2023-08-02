From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: backport OpenSSL 1.1.1t to the tree
Date: Wed, 02 Aug 2023 19:59:14 +0000
Message-ID: <244727.rc1282361393@nixpkgs.nixlore.dev>
In-Reply-To: <244727.rc1281838633@nixpkgs.nixlore.dev>
References: <244727@nixpkgs.nixlore.dev> <244727.rc1281838633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244727#discussion_r1282361393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -46,13 +54,35 @@ edk2 = buildStdenv.mkDerivation {
> [...]
> +    # Update the OpenSSL used APIs to 1.1.1t in EDK2…
> +    # OpenSSL3 PoC exist: https://patchew.org/EDK2/cover.1679026329.git.yi1.li@intel.com/
> +    # Unvendor only when OpenSSL3 support lands otherwise fix everything that breaks, I guess?
> +    patches = [
> +      # This patch has been reflowed for nixpkgs usage.
> +      # It drops submodule modification.
> +      # As the patch is too big for in-tree inclusion, we decided to web archive it
> +      # and fetch it.

> I would love if you would not do insinuations and be clear about what you would like out of it.

Sorry, **I did not mean to insinuate anything.**

Let me be totally explicit: *I* am not worried about this patch.  What I am worried about is how it looks to outsiders.  Also I am worried about other less-trustworthy people imitating this and pointing at this PR and saying "look it's okay @RaitoBezarius did it" and then I have to explain to them that I don't trust them as much as I trust you.


> As explained in the Nix file: https://github.com/NixOS/nixpkgs/pull/244727/files#diff-08eafc326951de5ee5ca50ad84a9b7b0668560086eb24c328dd270bea4db9bf4R57-R59

Is that the *only* obstacle to using upstream's patch verbatim?  I couldn't tell from the commit message (or this PR).  If that's the only obstacle I will figure out how to make this work.


> if you look at the delta, you will see that I only drop the `.gitmodules` part because fetchFromGitHub has no support for patching the git submodules section

(This is valuable information that should go in the commit message!)

Can't you just use `fetchpatch { excludes = ...;` to do that?  Then you could point the fetcher at upstream's bugzilla attachment and everything would be totally aboveboard.

If these were the only obstacles you encountered let me know and I can take over finishing this up; being release manager is a ton of work and this would be an easy way for me to lighten your burden.  After reading this PR I assumed the problem was some deep and fundamental UEFI thing rather than just "@(#*%@ nixpkgs `fetchpatch` and fetchers are a PITA".
