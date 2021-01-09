From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] target-isns: init at 0.6.8
Date: Sat, 09 Jan 2021 21:10:29 +0000
Message-ID: <108866.rc554473305@nixpkgs.nixlore.dev>
In-Reply-To: <108866.rc554453833@nixpkgs.nixlore.dev>
References: <108866@nixpkgs.nixlore.dev> <108866.rc554453833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108866#discussion_r554473305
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

Sure, CMAKE_INSTALL_PREFIX is a cmake feature. However, as it is now the patch breaks a standard FHS distro's installation: the config file would end up in e.g. /usr/etc or /usr/local/etc instead of /etc. I am not too familiar with cmake. What would be the right way to do this?
