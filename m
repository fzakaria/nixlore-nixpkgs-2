From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: take care not to create broken host key files
Date: Mon, 11 Oct 2021 14:36:34 +0000
Message-ID: <141258.rc726176801@nixpkgs.nixlore.dev>
In-Reply-To: <141258.rc726165026@nixpkgs.nixlore.dev>
References: <141258@nixpkgs.nixlore.dev> <141258.rc726165026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141258#discussion_r726176801
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -440,14 +440,19 @@ in
>  
>                  ${flip concatMapStrings cfg.hostKeys (k: ''
>                    if ! [ -f "${k.path}" ]; then

I also thought of this, but I'm not sure if this would allow a partial write go unnoticed. I think it depends very much on the file system and maybe it's flags in use, while the more verbose variant should be safe on all file systems. At least I hope so.
