From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] openssh/openssh_hpn: Fix CVE-2023-25136
Date: Tue, 14 Feb 2023 11:29:44 +0000
Message-ID: <216176.rc1105674498@nixpkgs.nixlore.dev>
In-Reply-To: <216176.patch.85ed14815e71@nixpkgs.nixlore.dev>
References: <216176@nixpkgs.nixlore.dev> <216176.patch.85ed14815e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216176#discussion_r1105674498
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -66,5 +82,6 @@ in
>      ];
>  
>      extraNativeBuildInputs = [ autoreconfHook ];
> +    extraMeta.knownVulnerabilities = [ "CVE-2023-25136" ];

I think this is false. The advisory claims the vulnerability was introduced in 9.1, this one is still on 9.0 so it seems to have dodged it.
