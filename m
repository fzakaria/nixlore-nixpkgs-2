From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocfft: split kernel compilation into separate derivations
Date: Fri, 12 May 2023 09:37:57 +0000
Message-ID: <230881.rc1192147493@nixpkgs.nixlore.dev>
In-Reply-To: <230881.rc1189397718@nixpkgs.nixlore.dev>
References: <230881@nixpkgs.nixlore.dev> <230881.rc1189397718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230881#discussion_r1192147493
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

Actually you're right, and it makes sense to use them custom this time.
Normally you don't have to specify them manually since the default is to build all, but since we're doing other stuff anyway this is fine.
