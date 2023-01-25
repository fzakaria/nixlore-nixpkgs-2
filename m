From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild overrides configuration.nix with weird XML 404 garbage
Date: Wed, 25 Jan 2023 20:00:34 +0000
Message-ID: <212614.c1404157208@nixpkgs.nixlore.dev>
In-Reply-To: <212614@nixpkgs.nixlore.dev>
References: <212614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212614#issuecomment-1404157208
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a suspicion but I don't have an aws account to verify.

1. The [ec2-metadata-fetcher.sh](https://github.com/NixOS/nixpkgs/blob/34ab27401705b3eb62fa1e3bf3d81c6e664b864e/nixos/modules/virtualisation/ec2-metadata-fetcher.sh) (invoked by [azure-image.nix](https://github.com/NixOS/nixpkgs/blob/34ab27401705b3eb62fa1e3bf3d81c6e664b864e/nixos/modules/virtualisation/amazon-image.nix#L76-L83) uses curl to [download a "user-data" file](https://github.com/NixOS/nixpkgs/blob/34ab27401705b3eb62fa1e3bf3d81c6e664b864e/nixos/modules/virtualisation/ec2-metadata-fetcher.sh#L65) from an AWS infrastructure server.
2. amazon-init.nix (also imported by amazon-image.nix) then tries to interpret that file as provisioning data. If it [matches a certain regex](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-init.nix#L29-L33), then it [copies](https://github.com/NixOS/nixpkgs/blob/34ab27401705b3eb62fa1e3bf3d81c6e664b864e/nixos/modules/virtualisation/amazon-init.nix#L45) that file to /etc/nixos/configuration.nix

If the file downloaded in step 1 is a 404, then this can result in /etc/nixos/configuration.nix to contain a 404 error message. So setting `virtualisation.amazon-init.enable = false;` could be a workaround. If this is really the root casue of the problem, then I assume AWS changed something that makes the ec2-metadata-fetcher.sh script fail now.
