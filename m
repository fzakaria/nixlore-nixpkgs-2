From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] makeSetupHook: support depsTargetTargetPropagated (fix using hooks when strictDeps)
Date: Sun, 01 Jan 2023 06:32:01 +0000
Message-ID: <208537.rc1059711492@nixpkgs.nixlore.dev>
In-Reply-To: <208537.patch.84e37a10ec32@nixpkgs.nixlore.dev>
References: <208537@nixpkgs.nixlore.dev> <208537.patch.84e37a10ec32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208537#discussion_r1059711492
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -1200,35 +1233,7 @@ fixupPhase() {
>  
>  
>      # Propagate dependencies & setup hook into the development output.
> -    declare -ra flatVars=(

Rest of the `fixupPhase` function does not seem to use any of these variables (`substituteAll` only captures environment variables) so this looks good to me.
