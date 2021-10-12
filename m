From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: take care not to create broken host key files
Date: Tue, 12 Oct 2021 10:29:08 +0000
Message-ID: <141258.rc726982754@nixpkgs.nixlore.dev>
In-Reply-To: <141258.rc726165026@nixpkgs.nixlore.dev>
References: <141258@nixpkgs.nixlore.dev> <141258.rc726165026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141258#discussion_r726982754
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -440,14 +440,19 @@ in
>  
>                  ${flip concatMapStrings cfg.hostKeys (k: ''
>                    if ! [ -f "${k.path}" ]; then

I just verified that `ssh-keygen` does in fact not create the file until the key has been generated, so my first bullet is not really an issue at this point. I simplified the PR to your proposed solution as it also solves our problem at hand.

Thanks!
