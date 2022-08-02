From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Tue, 02 Aug 2022 14:06:20 +0000
Message-ID: <183314.rc935641214@nixpkgs.nixlore.dev>
In-Reply-To: <183314.patch.c0f963a33805@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.patch.c0f963a33805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r935641214
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -514,6 +514,13 @@ sub in {
>                  }
>              }
>          }
> +        if ($dmUuid =~ /^LVM-/)
> +        {
> +            push @attrs, "  boot.initrd.services.lvm.enable = true;";

It was mentioned on matrix that this might result in the line being added to the config multiple times if there are multiple LVM/md devices. If that's the case, we definitely need to guard against it.
