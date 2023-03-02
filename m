From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperjam: init at 1.2
Date: Thu, 02 Mar 2023 11:05:17 +0000
Message-ID: <216782.rc1122926938@nixpkgs.nixlore.dev>
In-Reply-To: <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
References: <216782@nixpkgs.nixlore.dev> <216782.patch.4dc6fa5a7685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216782#discussion_r1122926938
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/paperjam/default.nix b/pkgs/applications/misc/paperjam/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "paperjam";
> +  version = "1.2";
> +
> +  src = fetchgit {
> +    url = "git://git.ucw.cz/paperjam.git";
> +    # by recording the exact commit, we can embed it into the binary
> +    # this can't be done automatically as fetchgit removes .git directory
> +    rev = "90173f436b39bfe39491aa356a218ac185618d1c";

Looking at the [Makefile](http://www.ucw.cz/gitweb/?p=paperjam.git;a=blob;f=Makefile;h=32c31b43ba2cb4caf057a197ab8e0884161049ea;hb=HEAD#l4), the binary would hardcode a tag name when built from a tag. Might as well use

```suggestion
    rev = "v${finalAttrs.version}";
```

That will also make it easier to update the package with `passthru.updateScript = gitUpdater { };` or other similar tooling.
