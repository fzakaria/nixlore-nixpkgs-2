From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lomiri.lomiri-url-dispatcher: init at 0.1.3
Date: Tue, 19 Dec 2023 11:38:58 +0000
Message-ID: <259377.rc1431291484@nixpkgs.nixlore.dev>
In-Reply-To: <259377.rc1430734684@nixpkgs.nixlore.dev>
References: <259377@nixpkgs.nixlore.dev> <259377.rc1430734684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259377#discussion_r1431291484
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix b/pkgs/desktops/lomiri/services/lomiri-url-dispatcher/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  nativeCheckInputs = [
> +    dbus
> +    sqlite
> +  ];
> +
> +  cmakeFlags = [
> +    "-DLOCAL_INSTALL=ON"
> +    "-Denable_mirclient=OFF"

No, this will never be switched on. Mirclient refers to usage of the Mir display protocol. That technology has been deprecated on paper since 2017, in code since 2019 with [Mir 1.4.0](https://github.com/MirServer/mir/releases/tag/v1.4.0), and removed throughout the Mir 2.x lifecycle (which we have packaged).

UBports still uses Mir 1.x and Mirclient, that's why this option defaults to on. I decided after some early testing that using Mir 1.x was too much of a hassle (among other reasons, it just didn't work on some of my hardware), so we're doing the same thing as Debian & using the Mir 2.x & Wayland porting work.
