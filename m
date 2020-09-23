From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/update-user-groups: Fix encoding issues + atomic writes
Date: Wed, 23 Sep 2020 08:59:46 +0000
Message-ID: <98544.rc493338533@nixpkgs.nixlore.dev>
In-Reply-To: <98544.patch.99406adaaee5@nixpkgs.nixlore.dev>
References: <98544@nixpkgs.nixlore.dev> <98544.patch.99406adaaee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98544#discussion_r493338533
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
> @@ -251,7 +249,7 @@ sub parseUser {
>  # Rewrite /etc/passwd. FIXME: acquire lock.
>  @lines = map { join(":", $_->{name}, $_->{fakePassword}, $_->{uid}, $_->{gid}, $_->{description}, $_->{home}, $_->{shell}) . "\n" }
>      (sort { $a->{uid} <=> $b->{uid} } (values %usersOut));
> -updateFile($uidMapFile, encode_json($uidMap));
> +updateFile($uidMapFile, to_json($uidMap));
>  updateFile("/etc/passwd", \@lines);
>  system("nscd --invalidate passwd");

Note that this still gets inconsistent when  multiple writers update multiple files in different order.
