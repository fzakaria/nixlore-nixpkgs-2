From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] avalonia-ilspy: Init at 7.2-rc
Date: Wed, 20 Jul 2022 12:21:19 +0000
Message-ID: <182196.rc925539260@nixpkgs.nixlore.dev>
In-Reply-To: <182196.rc925491958@nixpkgs.nixlore.dev>
References: <182196@nixpkgs.nixlore.dev> <182196.rc925491958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182196#discussion_r925539260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ilspy/default.nix b/pkgs/applications/misc/ilspy/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  version = "7.2-rc";
> +  description = ".NET assembly browser and decompiler.";
> +
> +  owner = "icsharpcode";
> +  repo = "AvaloniaILSpy";
> +
> +  src = fetchzip {
> +    url = "https://github.com/${owner}/${repo}/releases/download/v${version}/Linux.x64.Release.zip";

> This pattern is from different existing packages

Then the package uses an older style which is no longer prefered.
Substituting at all places possible makes the code way harder to read. If you only substitute what is really necessary (eg version) it makes things easier.
