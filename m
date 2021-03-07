From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: make home group-readable
Date: Sun, 07 Mar 2021 20:30:27 +0000
Message-ID: <115317.c792347018@nixpkgs.nixlore.dev>
In-Reply-To: <115317@nixpkgs.nixlore.dev>
References: <115317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115317#issuecomment-792347018
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, `/var/lib/nextcloud` is indeed not readable for the group, but the exec-permission is set and hence group-members can traverse through the structure, right? `data/`, `config/`, `apps/` and `store-apps` have read permissions for both user & group on my machine at least. Also, why does that only happen when `nextcloud-setup` is not invoked? It also sets the owning group of the files to `nextcloud` and then you'd run into the same problem, correct?

Finally, why 750 if you claim to make `/var/lib/nextcloud` world-readable?

I'm sorry, maybe I'm just blind atm and totally missing the point!
