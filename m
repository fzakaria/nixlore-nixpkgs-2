From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: pass nixpkgs-revision instead of nixpkgs
Date: Tue, 18 Apr 2023 16:43:57 +0000
Message-ID: <226061.rc1170311416@nixpkgs.nixlore.dev>
In-Reply-To: <226061.patch.ca08ad1a035a@nixpkgs.nixlore.dev>
References: <226061@nixpkgs.nixlore.dev> <226061.patch.ca08ad1a035a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226061#discussion_r1170311416
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/default.nix b/doc/default.nix
> @@ -1,6 +1,6 @@
>  { pkgs ? (import ./.. { }), nixpkgs ? { }}:
>  let
> -  doc-support = import ./doc-support { inherit pkgs nixpkgs; };
> +  doc-support = import ./doc-support { inherit pkgs; nixpkgs-revision = nixpkgs.revision; };

Does this work with `[nixpkgs]$ nix-build ./doc`?
