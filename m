From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm: compile with gcc9
Date: Fri, 21 Aug 2020 13:40:45 +0000
Message-ID: <95862.rc474704575@nixpkgs.nixlore.dev>
In-Reply-To: <95862.rc474678662@nixpkgs.nixlore.dev>
References: <95862@nixpkgs.nixlore.dev> <95862.rc474678662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95862#discussion_r474704575
X-GitHub-Login: raboof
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

I guess it's more stable to refer to the commit rather than the PR (which can be amended) - will update.
