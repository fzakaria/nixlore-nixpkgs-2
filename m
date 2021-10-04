From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Mon, 04 Oct 2021 11:59:59 +0000
Message-ID: <107056.rc721294180@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r721294180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +, szip
> +, enableHDF4 ? true
> +, hdf4
> +, hdf4-custom ? (hdf4.override {
> +    uselibtirpc = enableLibtirpc;
> +    szipSupport = enableSzip;
> +    inherit szip;
> +  })

I can vaguely remember that this is not working as intended under certain circumstances. I think the problems was that the variable is always defined and the fallback is never used. I think the easiest solution would be to supply those overrides by default for the hdf4 package via an override in top-level. Then we could removed the custom variant and just deal with the normal names.
