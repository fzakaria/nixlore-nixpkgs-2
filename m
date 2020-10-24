From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opustags: init at 1.3.0
Date: Sat, 24 Oct 2020 12:30:24 +0000
Message-ID: <101536.rc511429937@nixpkgs.nixlore.dev>
In-Reply-To: <101536.patch.af0eab7a7958@nixpkgs.nixlore.dev>
References: <101536@nixpkgs.nixlore.dev> <101536.patch.af0eab7a7958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101536#discussion_r511429937
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/opustags/default.nix b/pkgs/applications/audio/opustags/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "fmang";
> +    repo = "opustags";
> +    rev = version;
> +    sha256 = "09z0cdg20algaj2yyhfz3hxh1biwjjvzx1pc2vdc64n8lkswqsc1";
> +  };
> +
> +  cmakeFlags = [
> +    "-DCMAKE_INSTALL_PREFIX=$out"

Not needed here, cmake hook will add it for you:
https://github.com/NixOS/nixpkgs/blob/a6d56b9df9e822413fd4fa9f1e2564b3926d88f9/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L34
