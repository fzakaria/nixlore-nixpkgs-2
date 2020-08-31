From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ec2-metadata-fetcher: use IMDSv2, fetch public-ipv4 as well
Date: Mon, 31 Aug 2020 01:18:04 +0000
Message-ID: <96593.c683502975@nixpkgs.nixlore.dev>
In-Reply-To: <96593@nixpkgs.nixlore.dev>
References: <96593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96593#issuecomment-683502975
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, this is ready now. I have tested the images by building `amazon-image.nix` both with and without the `useImdsToken` parameter, and importing the resulting images using AWS VM Import/Export to use a custom AMI.

Haven't done any OpenStack testing, but I reworked the metadata fetcher to use an IMDS API version that's documented as compatible with OpenStack compute. (The original version in this file — `1.0` — didn't have the `public-ipv4` option.)

@copumpkin FYI since I've seen your name on a bunch of cloud stuff in this part of nixpkgs.
