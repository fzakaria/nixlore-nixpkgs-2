From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-zfs: init at 2.0
Date: Fri, 15 Jul 2022 15:41:15 +0000
Message-ID: <181596.rc922287047@nixpkgs.nixlore.dev>
In-Reply-To: <181596.r1040473132@nixpkgs.nixlore.dev>
References: <181596@nixpkgs.nixlore.dev> <181596.r1040473132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181596#discussion_r922287047
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/plugins/zfs.nix b/pkgs/servers/monitoring/plugins/zfs.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "check-zfs";
> +  version = "2.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "zlacelle";
> +    repo   = "nagios_check_zfs_linux";
> +    rev    = "33bea0671953a8891b46db6951f56c59a120a16c";
> +    sha256 = "gPLCNt6hp4E94s9/PRgsnBN5XXQQ+s2MGcgRFeknXg4=";

```suggestion
    owner = "zlacelle";
    repo = "nagios_check_zfs_linux";
    rev = version;
    sha256 = "gPLCNt6hp4E94s9/PRgsnBN5XXQQ+s2MGcgRFeknXg4=";
```

You can use `rec` to make `version` here inheritable.
