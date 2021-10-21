From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow overriding fetchFromGitLab protocol.
Date: Thu, 21 Oct 2021 18:20:58 +0000
Message-ID: <138033.rc733939515@nixpkgs.nixlore.dev>
In-Reply-To: <138033.patch.04b8e12ec768@nixpkgs.nixlore.dev>
References: <138033@nixpkgs.nixlore.dev> <138033.patch.04b8e12ec768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138033#discussion_r733939515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgitlab/default.nix b/pkgs/build-support/fetchgitlab/default.nix
> @@ -1,7 +1,7 @@
>  { fetchgit, fetchzip, lib }:
>  
>  # gitlab example
> -{ owner, repo, rev, domain ? "gitlab.com", name ? "source", group ? null
> +{ owner, repo, rev, protocol ? "https", domain ? "gitlab.com", name ? "source", group ? null

This should assert that protocol is either https or http. Everything else will not work, or did I miss a protocol? Also if there are only two options we could also rename the option to something like useTLS or useHTTPS.
