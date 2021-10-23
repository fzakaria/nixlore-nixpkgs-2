From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Sat, 23 Oct 2021 19:13:46 +0000
Message-ID: <141477.rc735004294@nixpkgs.nixlore.dev>
In-Reply-To: <141477.rc734998942@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev> <141477.rc734998942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#discussion_r735004294
X-GitHub-Login: eyJhb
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

If we were to go this route, shouldn't we create a yarn.lock from the upstream lockfile? Seems like it wouldn't be a good idea, to run different versions than upstream are
