From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerdevil: fix build with new ddcutil [blocks nixos-unstable]
Date: Sun, 28 Jun 2020 04:01:12 +0000
Message-ID: <91676.rc446596973@nixpkgs.nixlore.dev>
In-Reply-To: <91676.rc446579640@nixpkgs.nixlore.dev>
References: <91676@nixpkgs.nixlore.dev> <91676.rc446579640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91676#discussion_r446596973
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/powerdevil.nix b/pkgs/desktops/plasma-5/powerdevil.nix
> @@ -18,4 +18,10 @@ mkDerivation {
>    cmakeFlags = [
>      "-DHAVE_DDCUTIL=On"
>    ];
> +  patches = [
> +    # This fixes an issue where 'DDCA_Feature_List*' cannot be converted to
> +    # 'DDCA_Feature_List'.
> +    # This can probably be dropped on next update, maybe.

Reported upstream as https://bugs.kde.org/show_bug.cgi?id=423605. I’m not sure where one would send a patch, since https://phabricator.kde.org/source/powerdevil/ is marked “Inactive”.
