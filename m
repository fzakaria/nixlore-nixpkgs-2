From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 02:49:14 +0000
Message-ID: <153038.rc780728083@nixpkgs.nixlore.dev>
In-Reply-To: <153038.rc780727241@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.rc780727241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780728083
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/thelounge-packages-path.patch b/pkgs/development/node-packages/thelounge-packages-path.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/src/helper.js
> +@@ -110,6 +110,10 @@ function setHome(newPath) {
> + 	userLogsPath = path.join(homePath, "logs");
> + 	clientCertificatesPath = path.join(homePath, "certificates");
> + 
> ++	if (process.env.THELOUNGE_PACKAGES !== undefined) {
> ++		packagesPath = process.env.THELOUNGE_PACKAGES;
> ++	}

It's not, sadly. I had a conversation with an upstream maintainer and they're not interested in even considering something like this until a refactor of how they store data is done.
