From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sublime4: init at 4107
Date: Sat, 22 May 2021 22:32:17 +0000
Message-ID: <124057.rc637457922@nixpkgs.nixlore.dev>
In-Reply-To: <124057.rc637452652@nixpkgs.nixlore.dev>
References: <124057@nixpkgs.nixlore.dev> <124057.rc637452652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124057#discussion_r637457922
X-GitHub-Login: jtojnar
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

There are two main problems with libredirect:

- it is incomplete, we need to implement more functions like https://github.com/NixOS/nixpkgs/commit/90f3a237eb51d7e3173f1502d468e99ff777d1b9
- it is inherited by children and symbol clashing occurs – this happens a lot for me with ST (crashing child `git`)
