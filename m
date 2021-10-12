From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ssh: take care not to create broken host key files
Date: Tue, 12 Oct 2021 08:37:46 +0000
Message-ID: <141258.rc726891379@nixpkgs.nixlore.dev>
In-Reply-To: <141258.rc726165026@nixpkgs.nixlore.dev>
References: <141258@nixpkgs.nixlore.dev> <141258.rc726165026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141258#discussion_r726891379
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -440,14 +440,19 @@ in
>  
>                  ${flip concatMapStrings cfg.hostKeys (k: ''
>                    if ! [ -f "${k.path}" ]; then

For us, the original code fails on ext4 with journalling enabled, sure. Your proposed change would most likely fix this problem *in practice*. But I still see two potental failure modes which are not handled by just using `-s`:

  * The invocation of `ssh-keygen` itself may be interrupted at a point where e.g. some header has already been written out but the key itself was not generated / written. This is more likely than one may think because on first boot there's little entropy available and key generation may take several seconds. This is kind of the worst case because it does not even required a power loss trigger the problem.
  * The filesystem may present garbage data when a file is created very shortly before a power loss. I think no contemporary FS exposes this behavior but IIRC this problem existed at some point even for journaling FS.

If my proposed solution does what I intend it to do, both holes would be plugged.
