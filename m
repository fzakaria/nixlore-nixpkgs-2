From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: apply upstream patch for CVE-2022-0432
Date: Sun, 20 Feb 2022 12:56:41 +0000
Message-ID: <160723.rc810621986@nixpkgs.nixlore.dev>
In-Reply-To: <160723.patch.a8121ca80e04@nixpkgs.nixlore.dev>
References: <160723@nixpkgs.nixlore.dev> <160723.patch.a8121ca80e04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160723#discussion_r810621986
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -15,6 +15,13 @@ stdenv.mkDerivation rec {
>    # Putting the callPackage up in the arguments list also does not work.
>    src = if srcOverride != null then srcOverride else callPackage ./source.nix {};
>  
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/mastodon/mastodon/commit/4d6d4b43c6186a13e67b92eaf70fe1b70ea24a09.patch";

```suggestion
      name = "CVE-2022-0432.patch";
      url = "https://github.com/mastodon/mastodon/commit/4d6d4b43c6186a13e67b92eaf70fe1b70ea24a09.patch";
```
