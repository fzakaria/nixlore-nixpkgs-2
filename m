From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sonic-pi: 3.3.1 -> 4.0.3
Date: Fri, 18 Nov 2022 11:27:57 +0000
Message-ID: <180732.rc1026329983@nixpkgs.nixlore.dev>
In-Reply-To: <180732.rc1026045362@nixpkgs.nixlore.dev>
References: <180732@nixpkgs.nixlore.dev> <180732.rc1026045362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180732#discussion_r1026329983
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonic-pi/default.nix b/pkgs/applications/audio/sonic-pi/default.nix
> @@ -1,135 +1,228 @@
> [...]
> +  buildInputs = [
>      qtbase
> +    qtsvg
> +    qttools
>      qwt
> +    qscintilla
> +    kissfftFloat
> +    catch2_3

So unfortunately the API tests get built regardless of whether checks are run, so it is still needed in `buildInputs`. Also it would be target code and `checkInputs` should be for native host code regardless, right? (I guess the checks would probably fail then on cross build, if elixir cross ever gets fixed so that it can even get that far)
