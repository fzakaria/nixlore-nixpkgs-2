From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add derivation for ocs-url
Date: Thu, 07 Jul 2022 20:45:07 +0000
Message-ID: <180348.rc916267201@nixpkgs.nixlore.dev>
In-Reply-To: <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
References: <180348@nixpkgs.nixlore.dev> <180348.patch.1087880e0b8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180348#discussion_r916267201
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  meta.description = "Open Collaboration System for use with DE store websites";
> +  meta.license = lib.licenses.gpl3Only;
> +  meta.maintainers = [ lib.maintainers.SohamG ];
> +  meta.platforms = lib.platforms.linux;
> +  srcs = [
> +    (fetchgit {
> +      url = "https://www.opencode.net/dfn2/ocs-url.git";
> +      rev = "refs/tags/release-3.1.0";

[untested] It's customary to use tags without full qualifier. While at it you can reuse version from package version:

```suggestion
      rev = "release-${version}";
```
