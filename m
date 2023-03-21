From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nextcloud26: init at 26.0.0
Date: Tue, 21 Mar 2023 16:02:11 +0000
Message-ID: <222372.rc1143634376@nixpkgs.nixlore.dev>
In-Reply-To: <222372.rc1143626241@nixpkgs.nixlore.dev>
References: <222372@nixpkgs.nixlore.dev> <222372.rc1143626241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222372#discussion_r1143634376
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/patches/v26/0001-Setup-remove-custom-dbuser-creation-behavior.patch b/pkgs/servers/nextcloud/patches/v26/0001-Setup-remove-custom-dbuser-creation-behavior.patch
> @@ -0,0 +1,157 @@
> [...]
> +--- a/lib/private/Setup/MySQL.php
> ++++ b/lib/private/Setup/MySQL.php
> +@@ -145,62 +145,9 @@ class MySQL extends AbstractDatabase {
> + 	 * @param IDBConnection $connection
> + 	 */
> + 	private function createSpecificUser($username, $connection): void {
> +-		$rootUser = $this->dbUser;
> +-		$rootPassword = $this->dbPassword;

as a cleanup PR for v25 yes, but I wouldn't bother too much? you can do it :P
