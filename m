From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 08:03:19 +0000
Message-ID: <208478.rc1059877178@nixpkgs.nixlore.dev>
In-Reply-To: <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev> <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#discussion_r1059877178
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -1,8 +1,55 @@
> [...]
>  # compiler and linker that do not search in default locations,
>  # ensuring purity of components produced by it.
> +#
> +# It starts from prebuilt seed bootstrapFiles and creates series of
> +# nixpkgs instances (stages) to gradually rebuilt bootstrapFiles
> +# with nixpkgs equivalents of packages.
> +#
> +# Goals of the bootstrap process:

```suggestion
# Goals of the bootstrap process:
# 0. final stdenv must not reference any of the bootstrap files.
```
This is a separate goal from goal number 1 (on the next line), and stdenv already has achieved it.  Importantly, `allowedRequisites` provides an automated check that we won't accidentally lose this goal without noticing.

I fully support your more-ambitious goal (from #187225) of getting rid of the silly "copy libgcc_s hack".  If you manage to accomplish that, do you have any ideas on how we could add an automated check that would prevent people from copying things out of the bootstrap-files into stdenv?
