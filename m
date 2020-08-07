From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ephemeral: Patch to disable paid and native infobars
Date: Fri, 07 Aug 2020 23:42:47 +0000
Message-ID: <94626.rc467329180@nixpkgs.nixlore.dev>
In-Reply-To: <94626.patch.9908512cf9a7@nixpkgs.nixlore.dev>
References: <94626@nixpkgs.nixlore.dev> <94626.patch.9908512cf9a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94626#discussion_r467329180
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -28,6 +29,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1lzcwaczh601kwbx7fzg32nrzlg67asby7p86qy10qz86xf4g608";
>    };
>  
> +  patches = stdenv.lib.optionalString (disableInfobars) [

I don't have any particular comment to give about the PR as a whole, just that the parentheses on this line can be removed 🙂
```suggestion
  patches = stdenv.lib.optionalString disableInfobars [
```
