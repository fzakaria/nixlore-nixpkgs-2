From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] target-isns: init at 0.6.8
Date: Sat, 09 Jan 2021 20:56:12 +0000
Message-ID: <108866.rc554471974@nixpkgs.nixlore.dev>
In-Reply-To: <108866.rc554453833@nixpkgs.nixlore.dev>
References: <108866@nixpkgs.nixlore.dev> <108866.rc554453833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108866#discussion_r554471974
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/targetisns/install_prefix_path.patch b/pkgs/os-specific/linux/targetisns/install_prefix_path.patch
> @@ -0,0 +1,17 @@
> [...]
> + 
> + add_subdirectory(src)
> +-install(FILES target-isns.conf DESTINATION /etc/)
> ++install(FILES target-isns.conf DESTINATION ${CMAKE_INSTALL_PREFIX}/etc/)
> + install(FILES target-isns.8 DESTINATION ${CMAKE_INSTALL_PREFIX}/share/man/man8/)
> + if (SUPPORT_SYSTEMD)
> +-  install(FILES target-isns.service DESTINATION /usr/lib/systemd/system/)
> ++  install(FILES target-isns.service DESTINATION ${CMAKE_INSTALL_PREFIX}/usr/lib/systemd/system/)

`CMAKE_INSTALL_PREFIX` is not Nix specific, it's CMake-specific. It is also mentioned in their own tutorial: https://cmake.org/cmake/help/latest/guide/tutorial/index.html
