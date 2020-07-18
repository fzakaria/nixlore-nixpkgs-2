From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime4-dev: init at 4079
Date: Sat, 18 Jul 2020 20:13:02 +0000
Message-ID: <93437.rc456823785@nixpkgs.nixlore.dev>
In-Reply-To: <93437.patch.b1f47a406afa@nixpkgs.nixlore.dev>
References: <93437@nixpkgs.nixlore.dev> <93437.patch.b1f47a406afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93437#discussion_r456823785
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,153 @@
> [...]
> +  pname = "sublimetext4";
> +  packageAttribute = "sublime4${stdenv.lib.optionalString dev "-dev"}";
> +  binaries = [ "sublime_text" "plugin_host-3.3" "plugin_host-3.8" "crash_reporter" ];
> +  primaryBinary = "sublime_text";
> +  primaryBinaryAliases = [ "subl" "sublime" "sublime4" ];
> +  downloadUrl = "https://download.sublimetext.com/sublime_text_build_${buildVersion}_${arch}.tar.xz";
> +  versionUrl = "https://www.sublimetext.com/updates/4/dev_update_check";
> +  versionFile = builtins.toString ./packages.nix;

I'd name this `versions` since it's not a file
