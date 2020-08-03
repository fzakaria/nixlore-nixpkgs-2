From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkcut: init at 2.1.1
Date: Mon, 03 Aug 2020 17:10:30 +0000
Message-ID: <92990.rc464546298@nixpkgs.nixlore.dev>
In-Reply-To: <92990.patch.38b39526be5c@nixpkgs.nixlore.dev>
References: <92990@nixpkgs.nixlore.dev> <92990.patch.38b39526be5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92990#discussion_r464546298
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/inkcut/default.nix b/pkgs/applications/misc/inkcut/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  # QtApplication.instance() does not work during tests?
> +  doCheck = false;
> +
> +  postFixup = ''
> +    wrapQtApp $out/bin/inkcut
> +  '';

avoid double wrapping
```suggestion
  dontWrapQtApps = true;
  makeWrapperArgs = [ "''${qtWrapperArgs[@]}" ];
```
