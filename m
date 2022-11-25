From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rosetta: init module
Date: Fri, 25 Nov 2022 12:57:47 +0000
Message-ID: <202847.rc1032431376@nixpkgs.nixlore.dev>
In-Reply-To: <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
References: <202847@nixpkgs.nixlore.dev> <202847.patch.624ebdc10d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202847#discussion_r1032431376
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/rosetta.nix b/nixos/modules/virtualisation/rosetta.nix
> @@ -0,0 +1,49 @@
> [...]
> +    boot.binfmt.registrations.rosetta = {
> +      interpreter = "${cfg.mountPoint}/rosetta";
> +      magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x3e\x00'';
> +      mask = ''\xff\xff\xff\xff\xff\xfe\xfe\x00\xff\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
> +      preserveArgvZero = false;
> +      matchCredentials = true;
> +      fixBinary = true;
> +      wrapInterpreterInShell = false;

Maybe explain this line with a comment?
