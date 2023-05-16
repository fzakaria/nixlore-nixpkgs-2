From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud 21 -> 22 upgrade fails during upgrade of files app on 21.05
Date: Tue, 16 May 2023 17:59:40 +0000
Message-ID: <133021.c1550123744@nixpkgs.nixlore.dev>
In-Reply-To: <133021@nixpkgs.nixlore.dev>
References: <133021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133021#issuecomment-1550123744
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsure if this would solve author's issue, but an FYI for documentation purposes.  I ran into the same error message...

> UnexpectedValueException: The files of the app "files" were not correctly replaced before running the update

...while upgrading from nextcloud 24 to nextcloud 26.  24 -> 25 worked find, 25 -> 26 generated the error when I ran `nextcloud-occ upgrade`.

The underlying cause in my case was the nextcloud-setup.service failed to run.  That failed when it tried to update the permissions on the nextcloud data directory after I converted that folder to a symbolic link before the v26 upgrade.  Switching from the symbolic link to a bind-mount allowed the permissions to update, the nextcloud-setup.service completed, and the upgrade finished without the need for `nextcloud-occ upgrade`.
