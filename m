From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Tue, 09 Aug 2022 19:23:16 +0000
Message-ID: <171878.rc941722299@nixpkgs.nixlore.dev>
In-Reply-To: <171878.patch.6fa5ee6a4d42@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev> <171878.patch.6fa5ee6a4d42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#discussion_r941722299
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seafdav/default.nix b/pkgs/applications/networking/seafdav/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "seafdav";
> +  version = "8.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafdav";
> +    rev = "v${version}-server";

Upstream has a habit of pushing over existing tags, on other seafile component we end up using commit hashes.
Let's hope this is not the case here :crossed_fingers:
