From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Sun, 23 Jan 2022 23:13:32 +0000
Message-ID: <155134.rc790344776@nixpkgs.nixlore.dev>
In-Reply-To: <155134.rc790176857@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.rc790176857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r790344776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +in
> +python3Packages.buildPythonApplication rec {
> +  pname = "dbxfs";
> +  version = "1.0.58";
> +
> +  src = fetchgit {
> +    url = "https://thelig.ht/code/dbxfs";
> +    deepClone = true; # this repo doesn't support shallow cloning

Please fetch the pypi tarball that is found here https://pypi.org/project/dbxfs/#files . This is totally worth it because cloning the git repo without shallow and tags takes a quite a few seconds and downloading the tarball should be almost instant.
