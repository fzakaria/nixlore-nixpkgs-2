From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: take care not to create broken host key files
Date: Tue, 12 Oct 2021 09:05:07 +0000
Message-ID: <141258.rc726916385@nixpkgs.nixlore.dev>
In-Reply-To: <141258.rc726165026@nixpkgs.nixlore.dev>
References: <141258@nixpkgs.nixlore.dev> <141258.rc726165026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141258#discussion_r726916385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -440,14 +440,19 @@ in
>  
>                  ${flip concatMapStrings cfg.hostKeys (k: ''
>                    if ! [ -f "${k.path}" ]; then

but your solution is overly complex for a problem which might sometimes under really special conditions happen.
