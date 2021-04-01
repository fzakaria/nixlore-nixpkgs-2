From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.drivelib: init at 0.3.0, python3Packages.expiringdict: init at 1.2.1, git-annex-remote-googledrive: init at 1.3.0
Date: Thu, 01 Apr 2021 11:53:22 +0000
Message-ID: <104919.rc605594025@nixpkgs.nixlore.dev>
In-Reply-To: <104919.patch.e9f12cd9dbf6@nixpkgs.nixlore.dev>
References: <104919@nixpkgs.nixlore.dev> <104919.patch.e9f12cd9dbf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104919#discussion_r605594025
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix b/pkgs/applications/version-management/git-and-tools/git-annex-remote-googledrive/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "118w0fyy6pck8hyj925ym6ak0xxqhkaq2vharnpl9b97nab4mqg8";
> +  };
> +
> +  propagatedBuildInputs = [ annexremote drivelib GitPython tenacity humanfriendly ];
> +
> +  # while git-annex does come with a testremote command that *could* be used,
> +  # testing this special remote obviously depends on authenticating with google
> +  doCheck = false;

```suggestion
  doCheck = false;
  pythonImportsCheck = [ "git_annex_remote_googledrive" ];
```
