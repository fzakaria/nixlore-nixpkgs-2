From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nsd: atomically create state directories with appropriate mode
Date: Sun, 02 May 2021 06:58:28 +0000
Message-ID: <121427.rc624643358@nixpkgs.nixlore.dev>
In-Reply-To: <121427.rc624582681@nixpkgs.nixlore.dev>
References: <121427@nixpkgs.nixlore.dev> <121427.rc624582681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121427#discussion_r624643358
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nsd.nix b/nixos/modules/services/networking/nsd.nix
> @@ -930,20 +928,19 @@ in
> [...]
> -        mkdir -m 0700 -p "${stateDir}/private"
> -        mkdir -m 0700 -p "${stateDir}/tmp"
> -        mkdir -m 0700 -p "${stateDir}/var"
> +        install -dm 0700 -o ${username} -g ${username} ${stateDir}/private
> +        install -dm 0700 -o ${username} -g ${username} ${stateDir}/tmp
> +        install -dm 0700 -o ${username} -g ${username} ${stateDir}/var
> +
> +        chown ${username}:${username} -R "${stateDir}/var"

> Two lines above, you create ${stateDir}/var with the right owner and group. Is there a risk that this script is going to run against a state dir that already exists? If so, maybe it's worth adding a comment to explain this chown?

This chown here is applied recursively to the files inside `$state/var` which might already exist. The install statement serve a different purpose, it's here to create the directory on the first run.

------------------------

> Also, this chown is happening before the cat below. Does that mean ${stateDir}/don't touch anything in here will have the wrong owner/group?

You're right, my bad. In the grand scheme of things, this comment is part of nixpkgs, a public git repo though. I'm not sure we can consider that as a secret.
