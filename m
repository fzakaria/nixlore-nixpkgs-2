From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notepad-next: init at 0.5.1
Date: Mon, 09 May 2022 18:36:52 +0000
Message-ID: <169039.rc868310607@nixpkgs.nixlore.dev>
In-Reply-To: <169039.rc867499129@nixpkgs.nixlore.dev>
References: <169039@nixpkgs.nixlore.dev> <169039.rc867499129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169039#discussion_r868310607
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/notepad-next/default.nix b/pkgs/applications/editors/notepad-next/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # References
> +  #  https://github.com/dail8859/NotepadNext/blob/master/doc/Building.md
> +  #  https://github.com/dail8859/NotepadNext/issues/99
> +  postPatch = ''
> +    substituteInPlace ./src/NotepadNext/NotepadNext.pro --replace /usr $out
> +  '';
> +
> +  CXXFLAGS = "-std=gnu++1z";

They should probably change https://github.com/dail8859/NotepadNext/blob/8bcfc93ba41f8bc1150385864f8adf501d842762/src/Config.pri#L24 to what C++ standards they expect, then.
