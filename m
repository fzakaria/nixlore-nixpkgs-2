From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: take care not to create broken host key files
Date: Mon, 11 Oct 2021 14:22:54 +0000
Message-ID: <141258.rc726165026@nixpkgs.nixlore.dev>
In-Reply-To: <141258.patch.97e61a071d95@nixpkgs.nixlore.dev>
References: <141258@nixpkgs.nixlore.dev> <141258.patch.97e61a071d95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141258#discussion_r726165026
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -440,14 +440,19 @@ in
>  
>                  ${flip concatMapStrings cfg.hostKeys (k: ''
>                    if ! [ -f "${k.path}" ]; then

```suggestion
                  if ! [ -s "${k.path}" ]; then
```
or you just do this instead of creating a temp file, renaming, syncing and moving.
