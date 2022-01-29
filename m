From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findimagedupes: init at 2.19.1
Date: Sat, 29 Jan 2022 02:00:59 +0000
Message-ID: <144306.rc794983324@nixpkgs.nixlore.dev>
In-Reply-To: <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
References: <144306@nixpkgs.nixlore.dev> <144306.patch.f328da45aeb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144306#discussion_r794983324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/findimagedupes/default.nix b/pkgs/development/perl-modules/findimagedupes/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  # Work around the "unpacker appears to have produced no directories"
> +  setSourceRoot = "sourceRoot=`pwd`";
> +
> +  nativeBuildInputs = [ makeWrapper installShellFiles perlPackages.PodMarkdown ];
> +
> +  buildInputs = [ perl ] ++ (with perlPackages; [

```suggestion
  buildInputs = with perlPackages; [
```
perl should already be in there.
