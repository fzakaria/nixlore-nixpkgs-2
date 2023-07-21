From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/acme: add alternative option to set credentials
Date: Fri, 21 Jul 2023 11:37:18 +0000
Message-ID: <244477.c1645445924@nixpkgs.nixlore.dev>
In-Reply-To: <244477@nixpkgs.nixlore.dev>
References: <244477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244477#issuecomment-1645445924
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry no, we're not in agreement. To reiterate:

> By using systemd credentials, we expose a specific secret only to the 1 systemd unit that needs it, not the whole acme group. That is the difference!

This is already true for environmentFile, if its permissions are set correctly. It also inherently solves all three points you've highlighted in your last comment. No suffix check is required because all variables are in a secure file explicitly.

I do not want us to introduce another option which is loaded with a double duty, custom logic for handling those separate duties, and introduces an insecure path for configuring the certificate renewal credentials. At the very worst, a user can already set `systemd.services."acme-${name}".serviceConfig.Credentials` if they really want secrets in the store and don't want to use pkgs.writeText + environmentFile.

If what you want is an ability to set non-secret environment values like timeouts and such in your nix config, then the best solution I can think of is surfacing the fact that EnvironmentFile can be a list of paths or a single path, allowing you to use two files with a single cert - one with secrets and one with non secrets. This would simply be a case of changing the type on the environmentFile option.
