From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow overriding firefox addon src
Date: Fri, 20 Aug 2021 22:18:10 +0000
Message-ID: <134427.rc693244387@nixpkgs.nixlore.dev>
In-Reply-To: <134427.patch.9c80547cbe0c@nixpkgs.nixlore.dev>
References: <134427@nixpkgs.nixlore.dev> <134427.patch.9c80547cbe0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134427#discussion_r693244387
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchfirefoxaddon/default.nix b/pkgs/build-support/fetchfirefoxaddon/default.nix
> @@ -2,19 +2,23 @@
> [...]
> -
> -  inherit name;
> +let
>    extid = if fixedExtid == null then "nixos@${name}" else fixedExtid;
> +in
> +stdenv.mkDerivation {
> +  inherit name;
> +  inherit extid;

```suggestion
  inherit name extid;
```
