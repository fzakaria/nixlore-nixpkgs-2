From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Wed, 10 May 2023 06:07:27 +0000
Message-ID: <230881.rc1189397718@nixpkgs.nixlore.dev>
In-Reply-To: <230881.patch.9dc0b2f3b5fe@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev> <230881.patch.9dc0b2f3b5fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#discussion_r1189397718
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
> @@ -16,138 +16,40 @@
>  , fftwFloat
>  , buildTests ? false
>  , buildBenchmarks ? false
> +, gpuTargets ? [

I suggest using hip.gpuTargets and adding the xnacks.
