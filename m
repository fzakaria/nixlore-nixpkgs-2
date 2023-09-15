From: "abscondment" <abscondment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kustomize_4: init at 4.5.7
Date: Fri, 15 Sep 2023 15:58:29 +0000
Message-ID: <255225.rc1327502378@nixpkgs.nixlore.dev>
In-Reply-To: <255225.rc1327499331@nixpkgs.nixlore.dev>
References: <255225@nixpkgs.nixlore.dev> <255225.rc1327499331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255225#discussion_r1327502378
X-GitHub-Login: abscondment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kustomize/4.nix b/pkgs/development/tools/kustomize/4.nix
> @@ -0,0 +1,48 @@
> [...]
> +  # rev is the commit of the tag, mainly for kustomize version command output
> +  rev = "56d82a8378dfc8dc3b3b1085e5a6e67b82966bd7";
> +
> +  ldflags = let t = "sigs.k8s.io/kustomize/api/provenance"; in
> +    [
> +      "-s"
> +      "-X ${t}.version=${version}"
> +      "-X ${t}.gitCommit=${src.rev}"

@AndersonTorres ah, you're right. Bad copy from `default.nix` -- I've fixed it.
