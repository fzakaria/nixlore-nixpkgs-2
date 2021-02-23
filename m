From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] nomad_0_11: mark as insecure
Date: Tue, 23 Feb 2021 21:50:48 +0000
Message-ID: <114177.rc581414856@nixpkgs.nixlore.dev>
In-Reply-To: <114177.patch.88c30968edb5@nixpkgs.nixlore.dev>
References: <114177@nixpkgs.nixlore.dev> <114177.patch.88c30968edb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114177#discussion_r581414856
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/generic.nix b/pkgs/applications/networking/cluster/nomad/generic.nix
> @@ -36,5 +36,6 @@ buildGoPackage rec {
>      platforms = platforms.unix;
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ rushmorem pradeepchhetri endocrimes ];
> +    knownVulnerabilities = optional (versionOlder version "0.12.10") "CVE-2021-3283";

We have 0.12.10 in master. Should backport this version?
