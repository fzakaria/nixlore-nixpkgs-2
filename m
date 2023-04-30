From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mymcplus: init at 3.0.5
Date: Sun, 30 Apr 2023 00:37:27 +0000
Message-ID: <222015.rc1181145681@nixpkgs.nixlore.dev>
In-Reply-To: <222015.rc1181132698@nixpkgs.nixlore.dev>
References: <222015@nixpkgs.nixlore.dev> <222015.rc1181132698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222015#discussion_r1181145681
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mymcplus/default.nix b/pkgs/tools/filesystems/mymcplus/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    wxPython_4_2
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://git.sr.ht/~thestr4ng3r/mymcplus";
> +    description = "A PlayStation 2 memory card manager";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ ];

Oh you'd normally only want to add it to `pythonPackages` if it acts as a library, but in this case mymcplus is an application, so it would be best to continue with what you had before.

There's still ways to change the python version with `override`, but there's no need to have hydra actually build multiple versions of it.

Also, almost forgot, since it's an application you should be using `buildPythonApplication` instead of  `buildPythonPackage`.

If your curious to know more, here's the docs for python packaging: https://nixos.org/manual/nixpkgs/stable/#python
