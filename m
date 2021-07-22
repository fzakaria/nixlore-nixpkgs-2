From: "balodja" <balodja@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Thu, 22 Jul 2021 19:14:07 +0000
Message-ID: <122828.rc675095252@nixpkgs.nixlore.dev>
In-Reply-To: <122828.rc674662859@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.rc674662859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r675095252
X-GitHub-Login: balodja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/src-main.nix
> @@ -0,0 +1,7 @@
> +{
> +  url = "https://github.com/OpenModelica/OpenModelica/";
> +  rev = "08fd3f9144235f209a4ed7602bfadb32b1823628";
> +  sha256 = "0clgqk9ilnr43iyl5sdzwfzqpnw9amfy1npdgkpgm1wfnsvz6xrw";
> +  fetchSubmodules = true;
> +}
> +# Update with: nix run -f ./nixpkgs/default.nix nix-prefetch-git -c nix-prefetch-git 'https://github.com/OpenModelica/OpenModelica/' 'v1.17.0' --fetch-submodules

Sorry, that is impossible for two reasons:
* `fetchFromGitHub` does not fetch submodules for OpenModelica. I have tried that earlier.
* We use `src-main.nix` in two places -- in `mkderivation/default.nix` and in `omlibrary/update-src-libs.sh`. So it's better for that to be in a separate file.
