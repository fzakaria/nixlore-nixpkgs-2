From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 15.1.4 -> 15.2.2
Date: Sat, 06 Aug 2022 16:14:32 +0000
Message-ID: <183718.rc939546482@nixpkgs.nixlore.dev>
In-Reply-To: <183718.patch.8fb9c2cdd7c3@nixpkgs.nixlore.dev>
References: <183718@nixpkgs.nixlore.dev> <183718.patch.8fb9c2cdd7c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183718#discussion_r939546482
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundled-common/default.nix b/pkgs/development/ruby-modules/bundled-common/default.nix
> @@ -83,6 +84,8 @@ let
>      ${maybeCopyAll mainGemName}
>      cp ${gemFiles.gemfile} $out/Gemfile || ls -l $out/Gemfile
>      cp ${gemFiles.lockfile} $out/Gemfile.lock || ls -l $out/Gemfile.lock
> +
> +    ${lib.concatMapStringsSep "\n" (path: "cp -r ${path} $out/") additionalConfPaths}

can we use `lib.optionalString` for this bit?
