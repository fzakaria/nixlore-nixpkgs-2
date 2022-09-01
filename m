From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf: Patch out flakey test
Date: Thu, 01 Sep 2022 15:40:29 +0000
Message-ID: <189288.rc960813245@nixpkgs.nixlore.dev>
In-Reply-To: <189288.patch.dfd14bd58911@nixpkgs.nixlore.dev>
References: <189288@nixpkgs.nixlore.dev> <189288.patch.dfd14bd58911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189288#discussion_r960813245
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf/default.nix b/pkgs/development/tools/buf/default.nix
> @@ -26,6 +26,8 @@ buildGoModule rec {
>      ./skip_test_requiring_network.patch
>      # Skip TestWorkspaceGit which requires .git and commits.
>      ./skip_test_requiring_dotgit.patch
> +    # Skips the invalid_upstream test as it is flakey.

Can we add a note explaining that this is based on an upstream commit (maybe link to it) and that it thus can be removed when the package is updated to a version that includes that commit?
