From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm: compile with gcc9
Date: Fri, 21 Aug 2020 12:55:52 +0000
Message-ID: <95862.rc474678662@nixpkgs.nixlore.dev>
In-Reply-To: <95862.patch.1e66bf407b88@nixpkgs.nixlore.dev>
References: <95862@nixpkgs.nixlore.dev> <95862.patch.1e66bf407b88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95862#discussion_r474678662
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/helm/default.nix b/pkgs/applications/audio/helm/default.nix
> @@ -20,8 +31,17 @@
>  
>    CXXFLAGS = "-DHAVE_LROUND";
>  
> +  patches = [
> +    # gcc9 compatibility https://github.com/mtytel/helm/pull/233
> +    (fetchpatch {
> +      url = "https://github.com/mtytel/helm/pull/233.patch";

I don't know how to best explain this, but this URL is better, although the PR is merged:

[`cb611a8` (#233)](https://github.com/mtytel/helm/pull/233/commits/cb611a80bd5a36d31bfc31212ebbf79aa86c6f08.patch)
