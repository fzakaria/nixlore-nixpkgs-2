From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Fri, 11 Nov 2022 12:28:03 +0000
Message-ID: <200664.rc1020176146@nixpkgs.nixlore.dev>
In-Reply-To: <200664.patch.e23dc698987b@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev> <200664.patch.e23dc698987b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#discussion_r1020176146
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/vmware-workstation/default.nix b/pkgs/applications/virtualization/vmware-workstation/default.nix
> @@ -21,11 +22,15 @@
>  , libX11
>  , libXi
>  , kmod
> +, python2 ? enableMacOSGuests

that does not do what you think: if `python2` is ever removed from nixpkgs, this will replace `python2` by either `true` or `false` depending on the value of `enableMacOSGuests`
