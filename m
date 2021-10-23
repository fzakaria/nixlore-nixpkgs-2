From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Sat, 23 Oct 2021 18:17:50 +0000
Message-ID: <141477.rc734998942@nixpkgs.nixlore.dev>
In-Reply-To: <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev> <141477.patch.c319107a930f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#discussion_r734998942
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/default.nix b/pkgs/servers/monitoring/prometheus/default.nix
> @@ -9,27 +12,59 @@
> [...]
> -    sha256 = "0836ygyvld5skjycd7366i6vyf451s6cay5ng6c2fwq0skvp2gj2";
> +    sha256 = "1as6x5bsp7mxa4rp7jhyjlpcvzqm1zngnwvp73rc4rwhz8w8vm3k";
>    };
>  
>    goPackagePath = "github.com/prometheus/prometheus";
>  
> -  webui = mkYarnPackage {
> +  codemirrorNode = import ./webui/codemirror-promql {

Have you tried generating a `yarn.lock` on your own and use this? IIRC `node2nix` causes way more work than `yarn2nix` does in most cases, so I'd prefer to keep it.
