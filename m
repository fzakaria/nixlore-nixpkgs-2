From: "flexagoon" <flexagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.18.925 -> 0.19.138, use buildDotnetModule
Date: Thu, 04 Nov 2021 10:14:20 +0000
Message-ID: <144563.rc742698230@nixpkgs.nixlore.dev>
In-Reply-To: <144563.patch.f5b160b66e50@nixpkgs.nixlore.dev>
References: <144563@nixpkgs.nixlore.dev> <144563.patch.f5b160b66e50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144563#discussion_r742698230
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
> @@ -1,23 +1,32 @@
> [...]
> +  version = "0.19.138";
>  
> -  src = fetchurl {
> -    url = "https://github.com/Jackett/Jackett/releases/download/v${version}/Jackett.Binaries.Mono.tar.gz";
> -    sha256 = "1md0iy6sx0agsnvrj9m7bq1lvp5z34x7zv3pvwy4zw8b46w97mnz";
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;

Why did you do it like that? owner and repo never change, isn't it simpler to just specify "jackett"?
