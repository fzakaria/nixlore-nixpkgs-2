From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 15 May 2023 08:26:54 +0000
Message-ID: <201562.rc1193503909@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1055009710@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1055009710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1193503909
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  version = "5.5.1";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +
> +    fetchSubmodules = true;

In practice, i think it would be pretty hard to switch to our packages and i'm afraid this request could block this MR. Since nixpkgs fetches prebuild binaries, maybe we could also allow to fetch these submodules instead of using our own.

To provide some context, osquery uses their own dependencies to keep the support of old Linux distributions. So, if we switch to our own, we could also loose some osquery features.
