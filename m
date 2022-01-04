From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add minimal NixOS entrypoint
Date: Tue, 04 Jan 2022 11:51:26 +0000
Message-ID: <153211.rc778023204@nixpkgs.nixlore.dev>
In-Reply-To: <153211.rc777498800@nixpkgs.nixlore.dev>
References: <153211@nixpkgs.nixlore.dev> <153211.rc777498800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153211#discussion_r778023204
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/default.nix b/nixos/lib/default.nix
> @@ -0,0 +1,46 @@
> +let
> +  # The warning is in a top-level let binding so it is only printed once.
> +  inherit (import ../../lib) warn;

`import` is actually super cheap because Nix internally has a path to `Value` map. Expensiveness usually comes from a subsequent call, when the `Value` is a function, as is the case with `import <nixpkgs>` for example.

At first I figured naming lib here would be confusing, but it didn't occur to me that the name didn't have to be `lib`, which would have been shadowed.
