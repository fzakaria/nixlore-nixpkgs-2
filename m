From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Thu, 21 Sep 2023 21:46:41 +0000
Message-ID: <119856.c1730344135@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-1730344135
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased this PR and did a bunch of fixes:
- Use `set -euo pipefail` in the scripts, so if they fail for any reason the script will stop instead of continuing
- Remove deprecated options
- Always use EFI by default, because this is how most images are configured in OCI nowadays. There is still the option to use BIOS if you want
- Set `networking.useNetworkd = true`, because otherwise the `fetch-ssh-key.service` would fail for me, resulting in a VM without the proper SSH keys

I think this should fix most of the basic issues in this PR. Tested and it is working fine in my personal account.

There is a few outstanding other issues, but I think we could merge this PR as-is and work on then in the future, since this PR already has some value as-is (e.g.: people wanting to play with NixOS in Oracle Cloud, specially because of their generous Always Free tier).
