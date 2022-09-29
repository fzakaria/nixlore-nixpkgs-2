From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Thu, 29 Sep 2022 07:24:51 +0000
Message-ID: <189807.rc983158443@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc981962848@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc981962848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r983158443
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/fix-database-permissions.patch b/pkgs/servers/monitoring/uptime-kuma/fix-database-permissions.patch
> @@ -0,0 +1,12 @@
> [...]
> +index 0c9a45e6..cec31c7c 100644
> +--- a/server/server.js
> ++++ b/server/server.js
> +@@ -1583,6 +1583,7 @@ async function initDatabase(testMode = false) {
> +     if (! fs.existsSync(Database.path)) {
> +         log.info("server", "Copying Database");
> +         fs.copyFileSync(Database.templatePath, Database.path);
> ++        fs.chmodSync(Database.path, 0o755);

I agree, I was just trying not to introduce breaking changes, as I wish to merge the patch upstream. Will change perms to 640 for the patch and we'll see how it goes upstream
