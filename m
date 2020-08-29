From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ec2-metadata-fetcher: use IMDSv2, fetch public-ipv4 as well
Date: Sat, 29 Aug 2020 09:49:03 +0000
Message-ID: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to have this change make it to the 20.09 NixOS AMIs.

##### Motivation for this change

* Version 2 of the Instance MetaData Service (IMDS) is the new recommended way of fetching instance metadata on AWS: https://aws.amazon.com/blogs/security/defense-in-depth-open-firewalls-reverse-proxies-ssrf-vulnerabilities-ec2-instance-metadata-service/ and means NixOS AMIs can work in environments that are migrating away from permitting IMDSv1.
* I have a server in a private config that wants to know its external IPv4 address, otherwise it doesn't work properly. I intend to use a `readFile /etc/ec2-metadata/public-ipv4` in the configuration I push as instance userdata, so that I can launch EC2 instances running this server.
* Instances can change user data, public IPv4 address &c. over time, so it's correct to repopulate /etc/ec2-metadata on each boot.

###### Things done

* Tested that the changes produce a working image, by:
  - building the image using `nix-build ./nixos/release.nix -A amazonImage --arg supportedSystems '["x86_64-linux"]'` in the nixpkgs root;
  - importing that image using AWS VM import/export: https://docs.aws.amazon.com/vm-import/latest/userguide/what-is-vmimport.html
  - Booting the image on EC2, and ensuring that it's possible to log in, and metadata files exist.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96593
base-commit: 4f3475b113c93d204992838aecafa89b1b3ccfde
