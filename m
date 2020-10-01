From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix Darwin build
Date: Thu, 01 Oct 2020 22:48:04 +0000
Message-ID: <89674.rc498548802@nixpkgs.nixlore.dev>
In-Reply-To: <89674.rc498524611@nixpkgs.nixlore.dev>
References: <89674@nixpkgs.nixlore.dev> <89674.rc498524611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89674#discussion_r498548802
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -48,6 +48,7 @@ assert stdenv.isDarwin -> AudioToolbox != null
>         && Foundation != null
>         && libobjc != null
>         && VideoToolbox != null;
> +assert !stdenv.isDarwin -> numactl != null;

Is it your opinion that the statement before this one is also superfluous?
