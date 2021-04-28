From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.17.2 -> 0.18.0
Date: Wed, 28 Apr 2021 09:52:18 +0000
Message-ID: <120890.rc622015585@nixpkgs.nixlore.dev>
In-Reply-To: <120890.patch.36b4a44c2a90@nixpkgs.nixlore.dev>
References: <120890@nixpkgs.nixlore.dev> <120890.patch.36b4a44c2a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120890#discussion_r622015585
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tektoncd-cli/default.nix b/pkgs/applications/networking/cluster/tektoncd-cli/default.nix
> @@ -24,6 +24,8 @@ buildGoModule rec {
>    excludedPackages = "\\(third_party\\|cmd/docs\\)";
>  
>    preCheck = ''
> +    # Some tests try to write to the home dir
> +    export HOME="$TMPDIR"

Hum, we should report this upstream, because we really shouldn't 😓
