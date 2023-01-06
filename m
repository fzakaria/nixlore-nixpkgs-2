From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Fri, 06 Jan 2023 14:44:29 +0000
Message-ID: <209192.rc1063492525@nixpkgs.nixlore.dev>
In-Reply-To: <209192.rc1063482359@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev> <209192.rc1063482359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#discussion_r1063492525
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/cockpit/fix-cockpit-certificate-ensure.patch b/pkgs/servers/monitoring/cockpit/fix-cockpit-certificate-ensure.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/src/tls/cockpit-certificate-ensure.c
> ++++ b/src/tls/cockpit-certificate-ensure.c
> +@@ -43,7 +43,7 @@
> + 
> + // Cross-reference with cockpit-certificate-helper.in
> + #define COCKPIT_SELFSIGNED_FILENAME  "/cockpit/ws-certs.d/0-self-signed.cert"
> +-#define COCKPIT_SELFSIGNED_PATH      PACKAGE_SYSCONF_DIR COCKPIT_SELFSIGNED_FILENAME
> ++#define COCKPIT_SELFSIGNED_PATH      "/etc" COCKPIT_SELFSIGNED_FILENAME

It uses $out by default as prefix and because of that, cockpit can't write it's SSL certificate.
