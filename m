From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ytmdl: init at 2021.05.26
Date: Mon, 05 Jul 2021 11:13:11 +0000
Message-ID: <127000.rc663848417@nixpkgs.nixlore.dev>
In-Reply-To: <127000.patch.3e2dedb80525@nixpkgs.nixlore.dev>
References: <127000@nixpkgs.nixlore.dev> <127000.patch.3e2dedb80525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127000#discussion_r663848417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ytmdl/default.nix b/pkgs/tools/misc/ytmdl/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace "bs4" "beautifulsoup4"
> +  '';
> +
> +
> +  propagatedBuildInputs = [
> +    ffmpeg

I doubt this belongs in `propagatedBuildInputs`. Maybe you can use `makeWrapperArgs` to add it to `$PATH`?
