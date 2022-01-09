From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sun, 09 Jan 2022 02:32:13 +0000
Message-ID: <153038.rc780727241@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.fe20f479e9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r780727241
X-GitHub-Login: mweinelt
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

Is that something we could upstream?
