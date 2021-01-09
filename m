From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] target-isns: init at 0.6.8
Date: Sat, 09 Jan 2021 20:53:00 +0000
Message-ID: <108866.rc554471607@nixpkgs.nixlore.dev>
In-Reply-To: <108866.rc554453833@nixpkgs.nixlore.dev>
References: <108866@nixpkgs.nixlore.dev> <108866.rc554453833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108866#discussion_r554471607
X-GitHub-Login: markuskowa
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

OK, now the systemd files get actually installed, and end up in `lib/systemd/system`. 
I am a bit hesitant when comes to upstreaming such nix specific patches. It may take more time energy to explain the patch than just keeping in it nixpkgs.
