From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Fri, 15 Sep 2023 22:42:07 +0000
Message-ID: <255225.rc1327842824@nixpkgs.nixlore.dev>
In-Reply-To: <255225.patch.0259d84c22d5@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev> <255225.patch.0259d84c22d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#discussion_r1327842824
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/4.nix b/pkgs/development/tools/kustomize/4.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ldflags = let t = "sigs.k8s.io/kustomize/api/provenance"; in
> +    [
> +      "-s"
> +      "-X ${t}.version=${version}"
> +      "-X ${t}.gitCommit=${rev}"
> +    ];
> +
> +  src = fetchFromGitHub {

Usually this goes right after `version`.

Refs: https://github.com/jtojnar/nixpkgs-hammering/blob/main/explanations/attribute-ordering.md
