From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: separate dmenu from x11Support
Date: Fri, 20 Nov 2020 22:22:38 +0000
Message-ID: <104262.rc528002455@nixpkgs.nixlore.dev>
In-Reply-To: <104262.patch.118695a3500a@nixpkgs.nixlore.dev>
References: <104262@nixpkgs.nixlore.dev> <104262.patch.118695a3500a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104262#discussion_r528002455
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1251,6 +1251,8 @@ in
>  
>    pass = callPackage ../tools/security/pass { };
>  
> +  pass-nodmenu = callPackage ../tools/security/pass { dmenuSupport = false; };

you most likely want to do `pass = pass-nodmenu` as it's done for `pass-wayland`: otherwise, you'll use the wrong pass again when doing `pass-nodmenu.withExtensions`.
