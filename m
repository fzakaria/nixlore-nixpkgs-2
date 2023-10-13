From: "MatthewCash" <MatthewCash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: fix environment.profiles using parameter expansion
Date: Fri, 13 Oct 2023 03:54:06 +0000
Message-ID: <260764.c1760723168@nixpkgs.nixlore.dev>
In-Reply-To: <260764@nixpkgs.nixlore.dev>
References: <260764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260764#issuecomment-1760723168
X-GitHub-Login: MatthewCash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After applying
>
> `nixosTests.pam-oath-login` Has
>
> ```
> vm-test-run-pam-oath-login> machine # [   18.082909] login[1132]: pam_env(login:session): Expandable variables must be wrapped in {} <$XDG_STATE_HOME/nix/profile/lib/gtk-2.0:$XDG_STATE_HOME/nix/profile/lib/gtk-3.0:$XDG_STATE_HOME/nix/profile/lib/gtk-4.0:@{HOME}/.local/state/nix/profile/lib/gtk-2.0:@{HOME}/.local/state/nix/profile/lib/gtk-3.0:@{HOME}/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/@{PAM_USER}/lib/gtk-2.0:/etc/profiles/per-user/@{PAM_USER}/lib/gtk-3.0:/etc/profiles/per-user/@{PAM_USER}/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0> - ignoring
> ...
> ```
Like I mentioned earlier, we could wrap it in {}, but I still don't think it would work in PAM. If satisfying that test condition is important then I will change it.
