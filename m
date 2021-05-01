From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy-podcast: init at 3.0.0
Date: Sat, 01 May 2021 16:20:12 +0000
Message-ID: <121392.rc624531465@nixpkgs.nixlore.dev>
In-Reply-To: <121392.patch.75468c3907a7@nixpkgs.nixlore.dev>
References: <121392@nixpkgs.nixlore.dev> <121392.patch.75468c3907a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121392#discussion_r624531465
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/podcast.nix b/pkgs/applications/audio/mopidy/podcast.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    mopidy
> +    python3Packages.cachetools
> +    python3Packages.uritools
> +  ];
> +
> +  doCheck = false;

```suggestion
  checkInputs = with python3Packages; [
    pytestCheckHook
  ];
```

We really want tests enabled for python modules and application, to have some additional guarantees that they work.
