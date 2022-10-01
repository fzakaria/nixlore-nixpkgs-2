From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] directoryListingUpdater: init; enlightenment.enlightenment: add update script
Date: Sat, 01 Oct 2022 09:35:23 +0000
Message-ID: <191369.rc985076936@nixpkgs.nixlore.dev>
In-Reply-To: <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
References: <191369@nixpkgs.nixlore.dev> <191369.patch.19a47178461e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191369#discussion_r985076936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/common-updater/scripts/list-directory-versions b/pkgs/common-updater/scripts/list-directory-versions
> @@ -0,0 +1,47 @@
> [...]
> +parser.add_argument("--attr-path", default=os.environ.get('UPDATE_NIX_ATTR_PATH', ''), help="Attribute path of the package.")
> +parser.add_argument("--url", help="Url of the page that lists the package versions.")
> +parser.add_argument("--file", help="File name for writing debugging information.")
> +
> +if __name__ == "__main__":
> +    args = parser.parse_args()
> +
> +    pname = getattr(args, "pname")

Why not just use `args.pname`?
