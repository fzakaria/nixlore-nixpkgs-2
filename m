From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest: 5.16.14 -> 5.17
Date: Mon, 21 Mar 2022 13:47:21 +0000
Message-ID: <165086.rc831125770@nixpkgs.nixlore.dev>
In-Reply-To: <165086.patch.6824cfc9a9b1@nixpkgs.nixlore.dev>
References: <165086@nixpkgs.nixlore.dev> <165086.patch.6824cfc9a9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165086#discussion_r831125770
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-5.17.nix b/pkgs/os-specific/linux/kernel/linux-5.17.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  # modDirVersion needs to be x.y.z, will automatically add .0 if needed
> +  modDirVersion = if (modDirVersionArg == null) then concatStringsSep "." (take 3 (splitVersion "${version}.0")) else modDirVersionArg;
> +
> +  # branchVersion needs to be x.y
> +  extraMeta.branch = versions.majorMinor version;
> +
> +  # src = fetchurl {

Should this be here?

Also, looks like the `.tar.xz` version should work, based on glance at `kernel.org`'s suggested download URL.

Is there a reason to use the git snapshot instead?
