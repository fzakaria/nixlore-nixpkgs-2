From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 05 Jun 2023 07:40:12 +0000
Message-ID: <224366.rc1217655820@nixpkgs.nixlore.dev>
In-Reply-To: <224366.rc1217583751@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev> <224366.rc1217583751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#discussion_r1217655820
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ankisyncd/default.nix b/pkgs/servers/ankisyncd/default.nix
> @@ -1,68 +1,58 @@
> [...]
> +  # first, there might be a better way of doing this? But it works
> +  ankiSrc = fetchFromGitHub {
> +    owner = "ankitects";
> +    repo = "anki";
> +    rev = "2.1.60";
> +    hash = "sha256-hNrf6asxF7r7QK2XO150yiRjyHAYKN8OFCFYX0SAiwA=";
>      fetchSubmodules = true;
>    };

this has a few patches on top of anki, so needs a specific version to build -- if we update anki this will need to rebase the patches to build with the new version as well, and I'm not sure how timely upstream updates are in that respect (the sync protocol doesn't change all the time, so there should be no problem running with a slightly older anki version for its protocol definition, but I just haven't used this for long enough to tell)

I'll add a comment explaining this.
