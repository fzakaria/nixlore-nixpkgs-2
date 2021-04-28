From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli: 0.17.2 -> 0.18.0
Date: Wed, 28 Apr 2021 10:02:59 +0000
Message-ID: <120890.rc622024050@nixpkgs.nixlore.dev>
In-Reply-To: <120890.rc622015585@nixpkgs.nixlore.dev>
References: <120890@nixpkgs.nixlore.dev> <120890.rc622015585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120890#discussion_r622024050
X-GitHub-Login: 06kellyjac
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

Yeah can do. Ill get a full error log with the readonly home dir and post an issue
