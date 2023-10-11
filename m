From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeamViewer package missing systemd service
Date: Wed, 11 Oct 2023 09:22:47 +0000
Message-ID: <260390.c1757244507@nixpkgs.nixlore.dev>
In-Reply-To: <260390@nixpkgs.nixlore.dev>
References: <260390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260390#issuecomment-1757244507
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your error message
>Failed to start teamviewerd.service: Unit teamviewerd.service not found.
 
indicates that you are not using the provided systemd service from NixOS.

Teamviewer will only really work in NixOS with the service enabled. (See [here](https://search.nixos.org/options?channel=unstable&show=services.teamviewer.enable&from=0&size=50&sort=relevance&type=packages&query=teamview)). The reason we delete the provided systemd file is because we create a cusom one (https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/monitoring/teamviewer.nix)

Do you use NixOS? If so, did you enable the service?
