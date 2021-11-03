From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Wed, 03 Nov 2021 12:06:20 +0000
Message-ID: <141477.rc741871788@nixpkgs.nixlore.dev>
In-Reply-To: <141477.rc734998942@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev> <141477.rc734998942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#discussion_r741871788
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

I don't think we should stick with yarn, but move to npm.
Looked at this thread here - https://github.com/prometheus/prometheus/pull/9198 which also links this https://github.com/thanos-io/thanos/issues/4562 and it seems to be a general move.

There are some dependencies yarn can't handle as well, that npm handles well. So we could end up having a different set of dependencies than upstream, if we continue to use yarn.
