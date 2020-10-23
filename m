From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marker: init at 2020.04.04
Date: Fri, 23 Oct 2020 22:55:03 +0000
Message-ID: <100653.rc511188638@nixpkgs.nixlore.dev>
In-Reply-To: <100653.patch.7559a99131a4@nixpkgs.nixlore.dev>
References: <100653@nixpkgs.nixlore.dev> <100653.patch.7559a99131a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100653#discussion_r511188638
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/marker/default.nix b/pkgs/applications/editors/marker/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    "--prefix=${placeholder "out"}"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://fabiocolacio.github.io/Marker/";
> +    description = "Markdown editor for the Linux desktop";
> +    maintainers = with maintainers; [ trepetti ];
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```
Might want to ask upstream as to whether this is GPL or LGPL - https://github.com/fabiocolacio/Marker/blob/2020.04.04/src/marker.c#L6-L9 says LGPL3+ but the toplevel LICENSE.md is standard GPL.
