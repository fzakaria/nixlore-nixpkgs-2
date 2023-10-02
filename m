From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refactor: clean up neovim file
Date: Mon, 02 Oct 2023 18:03:28 +0000
Message-ID: <258407.rc1342996308@nixpkgs.nixlore.dev>
In-Reply-To: <258407.rc1342142033@nixpkgs.nixlore.dev>
References: <258407@nixpkgs.nixlore.dev> <258407.rc1342142033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258407#discussion_r1342996308
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -18,16 +18,8 @@
>  let
>    requiredLuaPkgs = ps: (with ps; [
>      lpeg
> -    luabitop
> -    mpack
>    ] ++ lib.optionals doCheck [

are these meaningless then https://github.com/neovim/neovim/blob/09a17f91d0d362c6e58bfdbe3ccdeacffb0b44b9/cmake.deps/CMakeLists.txt#L35 ? distributions are keen on using system libraries since it makes security updates, code review easier. I die a little bit inside everytime neovim vendors something (especially if it's just to avoid luarocks :s ). debian has a hardcore stance against vendoring, nixpkgs is more flexible but let's use system libraries if possible
