From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: take care not to create broken host key files
Date: Mon, 11 Oct 2021 19:50:33 +0000
Message-ID: <141258.rc726531130@nixpkgs.nixlore.dev>
In-Reply-To: <141258.rc726165026@nixpkgs.nixlore.dev>
References: <141258@nixpkgs.nixlore.dev> <141258.rc726165026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141258#discussion_r726531130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -440,14 +440,19 @@ in
>  
>                  ${flip concatMapStrings cfg.hostKeys (k: ''
>                    if ! [ -f "${k.path}" ]; then

If you are not using a journaling filesystem I think you will have far more problems than this.
