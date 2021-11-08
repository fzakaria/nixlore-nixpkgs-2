From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gitea module creates system user and group without reproducible UID/GID
Date: Mon, 08 Nov 2021 00:01:18 +0000
Message-ID: <145014.c962706733@nixpkgs.nixlore.dev>
In-Reply-To: <145014@nixpkgs.nixlore.dev>
References: <145014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145014#issuecomment-962706733
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md for further context.

UIDs/GIDs aren't unreproducible per-se, as soon as a UID is allocated for a user X (and saved in `/var/lib/nixos`), `users-groups.pl` will ensure that only X will ever get this UID (i.e. no other user can get the UID in question if X was removed). By backing up `/var/lib/nixos`, the re-install issue shouldn't be a problem anymore. Also, NFS supports different kinds of permission-mappings IIRC.

All in all, we're trying to avoid static UIDs/GIDs whenever possible, so I don't see such a change happening for `gitea` soon, hence I'm closing. If you'd like to discuss this more thoroughly, I'd suggest to do it in a separate issue instead since this is not a gitea problem.
