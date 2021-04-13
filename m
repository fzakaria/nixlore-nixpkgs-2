From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Sublime text 4
Date: Tue, 13 Apr 2021 17:48:16 +0000
Message-ID: <119351.rc612657385@nixpkgs.nixlore.dev>
In-Reply-To: <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
References: <119351@nixpkgs.nixlore.dev> <119351.patch.a762fa0b45d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119351#discussion_r612657385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
> @@ -0,0 +1,159 @@
> [...]
> +  pname = "sublimetext4";
> +  packageAttribute = "sublime4${stdenv.lib.optionalString dev "-dev"}";
> +  binaries = [ "sublime_text" "plugin_host-3.3" "plugin_host-3.8" "crash_reporter" ];
> +  primaryBinary = "sublime_text";
> +  primaryBinaryAliases = [ "subl" "sublime" "sublime4" ];
> +  downloadUrl = "https://download.sublimetext.com/sublime_text_build_${buildVersion}_${arch}.tar.xz";
> +  versionUrl = "https://www.sublimetext.com/updates/4/dev_update_check";
> +  versionFile = builtins.toString ./packages.nix;

```suggestion
  versionFile = lib.toString ./packages.nix;
```
