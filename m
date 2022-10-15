From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: don't error out if the directory inside the archive starts with a "."
Date: Sat, 15 Oct 2022 10:30:01 +0000
Message-ID: <191355.rc996286938@nixpkgs.nixlore.dev>
In-Reply-To: <191355.rc996204710@nixpkgs.nixlore.dev>
References: <191355@nixpkgs.nixlore.dev> <191355.rc996204710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191355#discussion_r996286938
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchzip/tests.nix b/pkgs/build-support/fetchzip/tests.nix
> @@ -12,6 +12,11 @@ in
> [...]
>      sha256 = "sha256-7sAOzKa+9vYx5XyndHxeY2ffWAjOsgCkXC9anK6cuV0=";
> -    postFetch = ''touch $out/filee'';
> +    postFetch = "touch $out/filee";
> +  };
> +
> +  hiddenDir = testers.invalidateFetcherByDrvHash fetchzip {
> +    url = "file://${./hiddendir.tar}";
> +    sha256 = "sha256-UgCM4p9hpU5IHKhnpgJLU6gFsD7RnniAaX+lxvCVmQg=";

I don't get it either, but if it works it works
