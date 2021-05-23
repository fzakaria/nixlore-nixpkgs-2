From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Sun, 23 May 2021 14:39:15 +0000
Message-ID: <124057.rc637556601@nixpkgs.nixlore.dev>
In-Reply-To: <124057.rc637452652@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev> <124057.rc637452652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#discussion_r637556601
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,148 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +
> +    dontWrapGApps = true; # non-standard location, need to wrap the executables manually
> +
> +    postFixup = ''
> +      sed -i 's#/usr/bin/pkexec#pkexec\x00\x00\x00\x00\x00\x00\x00\x00\x00#g' "$out/${primaryBinary}"

> it is inherited by children and symbol clashing occurs – this happens a lot for me with ST (crashing child `git`)

@jtojnar Could you check if these problems still occur for you? I made PR #124160 to try it easily.
