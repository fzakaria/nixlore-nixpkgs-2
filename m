From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 8.4p1 -> 8.8p1
Date: Tue, 04 Jan 2022 17:35:58 +0000
Message-ID: <153475.rc778266326@nixpkgs.nixlore.dev>
In-Reply-To: <153475.patch.95fee491d98b@nixpkgs.nixlore.dev>
References: <153475@nixpkgs.nixlore.dev> <153475.patch.95fee491d98b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153475#discussion_r778266326
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -19,29 +19,24 @@ in
> [...]
>  
>      extraPatches = [
> -      ./ssh-keysign-8.4.patch
> +      ./ssh-keysign-8.5.patch
>  
> -      # See https://github.com/openssh/openssh-portable/pull/206
> -      ./ssh-copy-id-fix-eof.patch
> +      ./ssh-hpn.patch

This is a large patch without any comment on:

* Where exactly it is from and how one should update it (couldn't this be made a `fetchPatch`)?
* How this patch comes into existence; you write
  > using patches from the FreeBSD port `security/openssh-portable` which is regularly maintained
  but it should be explained, in comments, what the process for maintaining it if the HPN upstream repo of `rapier1` hasn't made the update yet.
