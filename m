From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcollab: init at 0.3.4.1
Date: Sat, 24 Oct 2020 18:48:59 +0000
Message-ID: <101446.rc511502232@nixpkgs.nixlore.dev>
In-Reply-To: <101446.rc511437646@nixpkgs.nixlore.dev>
References: <101446@nixpkgs.nixlore.dev> <101446.rc511437646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101446#discussion_r511502232
X-GitHub-Login: fgaz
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

It was a problem on my end, sorry for the noise.

It turns out, after making the switch to vim many years ago, I misinterpreted how [it renders the newline character at the end](https://stackoverflow.com/questions/15639511/vim-show-newline-at-the-end-of-file), and, like the person in that stackoverflow question, I started putting double newlines at the end of most files I created, imitating what I did with other less unix-y editors. That includes 33 of my 49 nix packages that I now have to fix :facepalm: :facepalm: :facepalm:.

Fortunately when reviewing I usually look at the handy "no newline at the end of file" in github, so this should be the first time I actually tell someone else to do the wrong thing...
