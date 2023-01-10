From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prowlarr: Add dataDir config option
Date: Tue, 10 Jan 2023 16:55:22 +0000
Message-ID: <195273.c1377565056@nixpkgs.nixlore.dev>
In-Reply-To: <195273@nixpkgs.nixlore.dev>
References: <195273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195273#issuecomment-1377565056
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An idea: we can probably use DynamicUser=, SupplementaryGroups=, BindPaths= and setgid bit and/or POSIX ACLs on the state directory. (And have a boundary directory like /var/lib/private, to prevent access by users not in the SupplementaryGroup=, or re-used DynamicUser= UIDs..)

Yes, that sounds more complicated, but now sharing is opt-in and managed by group membership, instead of having to run multiple different services under the same UID. Also, `dataDir` options that are absolute paths break when passed to systemd StateDirectory=, so I think we should come up with something that plays along with systemd.
