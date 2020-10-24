From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcollab: init at 0.3.4.1
Date: Sat, 24 Oct 2020 13:50:30 +0000
Message-ID: <101446.rc511461618@nixpkgs.nixlore.dev>
In-Reply-To: <101446.rc511437646@nixpkgs.nixlore.dev>
References: <101446@nixpkgs.nixlore.dev> <101446.rc511437646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101446#discussion_r511461618
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ptcollab/default.nix b/pkgs/applications/audio/ptcollab/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    homepage = "https://yuxshao.github.io/ptcollab/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    platforms = platforms.all;
> +    # Requires Qt5.15
> +    broken = stdenv.hostPlatform.isDarwin;
> +  };
> +}

> `insert_final_newline` means that we enforce a linefeed on the final line

I get that. But I'm confused what exactly he's seeing different there. Maybe his own editor is removing the newline?

I use `vim_configure` with the `editorconfig-vim` plugin, and the linefeed on the last line *seemed* there. Both when checking from within `vim` with `:set list` and when checking after writing the file to disk with `xxd`…

![grafik](https://user-images.githubusercontent.com/23431373/97083429-3d613280-1610-11eb-9a55-49e3bd451d9e.png)
![grafik](https://user-images.githubusercontent.com/23431373/97083435-4e11a880-1610-11eb-84a5-7aff61bb3daf.png)

I've recommitted, this time without the *extra* extra newline again. Is this still a problem you're seeing on your end? :confused:
