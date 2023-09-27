From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fix sshd.conf validity check
Date: Wed, 27 Sep 2023 21:03:37 +0000
Message-ID: <257721.rc1339213871@nixpkgs.nixlore.dev>
In-Reply-To: <257721.patch.7b9ac9b4b8d5@nixpkgs.nixlore.dev>
References: <257721@nixpkgs.nixlore.dev> <257721.patch.7b9ac9b4b8d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257721#discussion_r1339213871
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
> @@ -583,7 +583,7 @@ in
>            (lport: "sshd -G -T -C lport=${toString lport} -f ${sshconf} > /dev/null")

Just to be sure/document the reasoning: 
We don't need the escaping here, as `lport` is always just an integer and thus won't cause any harm.
