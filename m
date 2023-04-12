From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_rssh: init at unstable-2023-01-09
Date: Wed, 12 Apr 2023 03:49:32 +0000
Message-ID: <209962.rc1163564504@nixpkgs.nixlore.dev>
In-Reply-To: <209962.rc1131674200@nixpkgs.nixlore.dev>
References: <209962@nixpkgs.nixlore.dev> <209962.rc1131674200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209962#discussion_r1163564504
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam_rssh/default.nix b/pkgs/os-specific/linux/pam_rssh/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  pname = "pam_rssh";
> +  version = "unstable-2023-01-12";
> +
> +  src = fetchFromGitHub {
> +    owner = "z4yx";
> +    repo = pname;
> +    rev = "773823b9a8605436e5bcfabd1c3ff8deb8503f43";
> +    hash = "sha512-rAr4ugo+IaxOKXtfEq9stK4edodork2uz10trHDv9MN4Oc296uDQjLh8Sle04Z4mbW56rWlT8eHrW6YpqGHFpw==";

It is supported, but sha512 will be downgraded to sha256. See [this update log][1] for an example.

I opened an issue on nixpkgs-update to track this: https://github.com/ryantm/nixpkgs-update/issues/350

[1]: https://r.ryantm.com/log/wasabibackend/2023-04-08.log
