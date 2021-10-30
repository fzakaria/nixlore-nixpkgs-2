From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: 1.4.1 -> 1.5.0
Date: Sat, 30 Oct 2021 14:22:26 +0000
Message-ID: <143829.rc739659484@nixpkgs.nixlore.dev>
In-Reply-To: <143829.patch.e33e6a064d36@nixpkgs.nixlore.dev>
References: <143829@nixpkgs.nixlore.dev> <143829.patch.e33e6a064d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143829#discussion_r739659484
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -1,14 +1,10 @@
> [...]
> -  name = "${pname}-${version}";
> -
> -  owner = "rubjo";
> -  repo = pname;
> -  rev = "v${version}";
> +  version = "1.5.0";
> +in
> +fetchzip {

Could you provide some motivation for reverting to `fetchzip` instead of `fetchFromGitHub`?

The latter is more declarative and may quickly accommodate new URL format if GttHub someday decides to change its endpoint for files. Also, it's a bit out of scope for a simple package update :)
