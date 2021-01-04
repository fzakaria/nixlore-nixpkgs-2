From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update default to Nextcloud 20
Date: Mon, 04 Jan 2021 22:36:31 +0000
Message-ID: <108419.c754265000@nixpkgs.nixlore.dev>
In-Reply-To: <108419@nixpkgs.nixlore.dev>
References: <108419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108419#issuecomment-754265000
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retroactively changing the default on 20.09 is not just a breaking change, but effectively breaks the upgrade path from 20.03: the problem with Nextcloud (and the main reason for this complex package-selection thing) is that they don't support upgrades across multiple major releases (i.e. you can't go from v18 to v20).

The whole point of this `.package` option is that one can install an arbitrary Nextcloud version while we (as maintainers) can set "conservative" defaults for working upgrade paths. In your case it would be sufficient to set `services.nextcloud.package = pkgs.nextcloud20;`.

Regarding CVE-2020-8259 and CVE-2020-8152: both vulnerabilities affect the encryption module which is turned off by default (IIRC it can only be enabled in the admin UI anyways). It's unfortunate that Nextcloud upstream doesn't care about older yet still active majors and rates security issues as "Low" even though the CVEs are rated as "High" by e.g. NIST, but that's where we are.
In other words: if you don't use the affected features it's still OK to use `nextcloud19` (which can be allowed by setting `      nixpkgs.config.permittedInsecurePackages = ["nextcloud-19.0.6"];`.
