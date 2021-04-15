From: "noonien" <noonien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: extraConfig goes first
Date: Thu, 15 Apr 2021 18:41:03 +0000
Message-ID: <119353.c820650730@nixpkgs.nixlore.dev>
In-Reply-To: <119353@nixpkgs.nixlore.dev>
References: <119353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119353#issuecomment-820650730
X-GitHub-Login: noonien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I should have mentioned it previously, but, the motivation for this change is to permit improving security for accessing the libvirt socket.

Since accessing the libvirt socket can basically give users root access, (like the docker socket does), and, because due to the way the module is currently written, the only way of accessing the socket as a non-root user, is to add it to the libvirt group, which basically makes `sudo` authentication useless.

The change I proposed, fixes this by allowing the necessary settings to be made so that libvirt can do SASL authentication, using PAM, which means adding a user to the libvirt group doesn't automatically give the user non-authenticated root access
