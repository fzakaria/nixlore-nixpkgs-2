From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable spice usb redirection when libvirtd is enabled
Date: Sat, 06 Feb 2021 13:55:42 +0000
Message-ID: <112051.c774481179@nixpkgs.nixlore.dev>
In-Reply-To: <112051@nixpkgs.nixlore.dev>
References: <112051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112051#issuecomment-774481179
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I disagree with this change. This only makes sense for the system running the libvirt _client_, not the one running the daemon. USB devices from the machine running the daemon can also be added as host USB devices rather than via SPICE, which has the additional benefit of being more robust since it doesn't rely on a running client.
