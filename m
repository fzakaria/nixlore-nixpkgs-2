From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Mon, 02 Jan 2023 21:10:12 +0000
Message-ID: <208766.c1369206302@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1369206302
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does setting `users.users.root.initialHashedPassword = null` fix it?

I'm not great at following Perl code, but it looks like `initialHashedPassword` may override `hashedPassword` unconditionally when a user is first created (see code [here](https://github.com/NixOS/nixpkgs/blob/677ed08a50931e38382dbef01cba08a8f7eac8f6/nixos/modules/config/update-users-groups.pl#L215-L223)), which is always true when `users.mutableUsers = false`, and root's `initialHashedPassword` value is defaulted to `"!"`: https://github.com/NixOS/nixpkgs/blob/677ed08a50931e38382dbef01cba08a8f7eac8f6/nixos/modules/config/users-groups.nix#L539-L546
