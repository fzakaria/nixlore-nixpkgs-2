From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.netaddr: 0.7.19 -> 0.8.0
Date: Fri, 18 Sep 2020 12:28:02 +0000
Message-ID: <98151.rc490914373@nixpkgs.nixlore.dev>
In-Reply-To: <98151.rc490516212@nixpkgs.nixlore.dev>
References: <98151@nixpkgs.nixlore.dev> <98151.rc490516212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98151#discussion_r490914373
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netaddr/default.nix b/pkgs/development/python-modules/netaddr/default.nix
> @@ -4,33 +4,22 @@
> [...]
> -      sha256 = "0s1cdn9v5alpviabhcjmzc0m2pnpq9dh2fnnk2x96dnry1pshg39";
> -    })
> -  ];
> +  checkInputs = [ glibcLocales pytest ]
> +    ++ stdenv.lib.optionals (pythonOlder "3.7") [ importlib-resources ] ;
>  
>    meta = with stdenv.lib; {
>      homepage = "https://github.com/drkjam/netaddr/";

I generally prefer to point the homepage to what would make the most sense for users, not maintainers (i.e. documentation, not the repository), under the assumption that maintainers can find the repository themselves (though to be fair that's mostly for packages using ``fetchFromGitHub``, so the GitHub is obvious).

The ``nixpkgs`` manual also hints at this, by showing the GNU manual in ``homepage``. There's a not-used-enough ``meta.downloadPage`` attribute that the GitHub link would best fit in:
``downloadPage = "https://github.com/netaddr/netaddr/releases";``
