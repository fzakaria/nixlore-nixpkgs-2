From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clifm: init at 1.1
Date: Fri, 04 Jun 2021 08:34:07 +0000
Message-ID: <125052.rc645394048@nixpkgs.nixlore.dev>
In-Reply-To: <125052.rc645369653@nixpkgs.nixlore.dev>
References: <125052@nixpkgs.nixlore.dev> <125052.rc645369653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125052#discussion_r645394048
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clifm/default.nix b/pkgs/applications/misc/clifm/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, lib, fetchFromGitHub, makeWrapper, libcap, acl, file, readline
> +, withRemoteSupport ? true, sshfs, curlftpfs, cifs-utils
> +, withCompressionSupport ? true, atool, archivemount, cdrkit, p7zip, cdrtools
> +, withIconSupport ? false, icons-in-terminal ? null

icons-in-terminal is a shell script and it is not on nixpkgs. However, like other extensions, it can be wrapped by user, so I remove it from dependencies.
