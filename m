From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Fri, 13 Aug 2021 02:12:56 +0000
Message-ID: <131118.c898107115@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-898107115
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu, sure, in the case of `syncoid` pulling datasets it seems necessary to be able to add at least `change-key` to the `zfs allow` on the target . Do you feel comfortable writing a PR introducing two options (say, `sourceAllow` and `targetAllow`) for customizing that globally and per dataset (following what is done for `sshKey`)?
The type could be `listOf (enum [ "bookmark" "hold" ... ])` but `listOf str` would be more simpleand future-proof and should be well enough.
