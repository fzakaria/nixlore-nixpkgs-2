From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Mon, 20 Oct 2025 15:27:19 +0000
Message-ID: <207187.rc2445354093@nixpkgs.nixlore.dev>
In-Reply-To: <207187.r3356918349@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev> <207187.r3356918349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#discussion_r2445354093
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -143,60 +143,4 @@ rec {
> [...]
> -    let
> -      failedAssertions = map (x: x.message) (filter (x: !x.assertion) assertions);
> -    in
> -    if failedAssertions != [ ] then
> -      throw "\nFailed assertions:\n${concatStringsSep "\n" (map (x: "- ${x}") failedAssertions)}"
> -    else
> -      showWarnings warnings val;
> -

This needs to stick around or be deprecated, not removed.
