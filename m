From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 11:04:38 +0000
Message-ID: <121250.rc623795279@nixpkgs.nixlore.dev>
In-Reply-To: <121250.patch.937778051f4a@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev> <121250.patch.937778051f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#discussion_r623795279
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -1,21 +1,22 @@
> [...]
> -  propagatedBuildInputs = with python3Packages; [
> +  propagatedBuildInputs = (with python3Packages; [
>      b2sdk
>      class-registry
>      phx-class-registry
>      setuptools
> +  ]) ++ [
> +    setuptools_scm

setuptools-scm belongs into nativeBuildInputs because it is not required at runtime.
