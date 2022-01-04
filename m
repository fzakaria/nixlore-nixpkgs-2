From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 8.4p1 -> 8.8p1
Date: Tue, 04 Jan 2022 20:18:05 +0000
Message-ID: <153475.rc778362127@nixpkgs.nixlore.dev>
In-Reply-To: <153475.rc778266326@nixpkgs.nixlore.dev>
References: <153475@nixpkgs.nixlore.dev> <153475.rc778266326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153475#discussion_r778362127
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

Thanks, the `fetchpatch` makes it better.

---

Please also put the motivation, e.g. something like

> Using patches from the FreeBSD port `security/openssh-portable` instead of the upstream https://github.com/rapier1/openssh-portable/ because the former is more regularly maintained

into the comment on top of it.
