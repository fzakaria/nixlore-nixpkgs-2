From: "gbiscuolo" <gbiscuolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Sat, 28 Aug 2021 10:43:02 +0000
Message-ID: <135544.c907608175@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-907608175
X-GitHub-Login: gbiscuolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Ma27,

OK, it's almost for sure a **state-corruption** issue **in the database** :-(
(I really wish it could be fixable... but I can't find **where** is the issue)

> So, first of all, I tried to reproduce the problem with your config (by using it and setting `maintenance` to `false` before applying it to a freshly deployed Nextcloud 22.0 in a nixos-container) and I **cannot** reproduce the issue.

Thank you for your support Maximilian, as I said (https://github.com/NixOS/nixpkgs/issues/135544#issue-977966906) I have other instances configured in the same way and I was able to upgrade with no issues... so I was almost sure it was a state-corruption issue.  Now thanks to your help I'm absolutely sure.

> Also, another thing, what was the initial version of Nextcloud you deployed?

In the new instance (in the SW2cloud container, connecting to the cloned databse) I've deployed ver. `22.0.0.11` and it does not start.

In the "old" instance (SWcloud container), the very first NC I deployed was NC18, upgrdaded version-by-versioni until 22.0.0, now 22.1.0 in NixOS.

> And do you have any "exotic" apps (or plugins or whatever) installed?

This is the list of installed plugins in the new instance (in SW2cloud clontainer):

```
#$ nixos-container run SW2cloud -- nextcloud-occ app:list
Nextcloud or one of the apps require upgrade - only a limited number of commands are available
You may use your browser or the occ upgrade command to do the upgrade
Enabled:
  - accessibility: 1.7.0
  - activity: 2.15.0
  - circles: 22.1.0
  - cloud_federation_api: 1.4.0
  - comments: 1.11.0
  - contactsinteraction: 1.2.0
  - dashboard: 7.1.0
  - dav: 1.18.0
  - federatedfilesharing: 1.11.0
  - federation: 1.11.0
  - files: 1.16.0
  - files_pdfviewer: 2.3.0
  - files_rightclick: 1.1.0
  - files_sharing: 1.13.2
  - files_trashbin: 1.11.0
  - files_versions: 1.14.0
  - files_videoplayer: 1.11.0
  - firstrunwizard: 2.11.0
  - logreader: 2.7.0
  - lookup_server_connector: 1.9.0
  - notifications: 2.10.1
  - oauth2: 1.9.0
  - password_policy: 1.12.0
  - photos: 1.4.0
  - privacy: 1.6.0
  - provisioning_api: 1.11.0
  - recommendations: 1.1.0
  - serverinfo: 1.12.0
  - settings: 1.3.0
  - sharebymail: 1.11.0
  - support: 1.5.0
  - survey_client: 1.10.0
  - systemtags: 1.11.0
  - text: 3.3.0
  - theming: 1.12.0
  - twofactor_backupcodes: 1.10.1
  - updatenotification: 1.11.0
  - user_status: 1.1.1
  - viewer: 1.6.0
  - weather_status: 1.1.0
  - workflowengine: 2.3.0
Disabled:
  - admin_audit
  - encryption
  - files_external
  - nextcloud_announcements
  - user_ldap
```

I'll try disabling them one by one.

> And, can you please stop quoting entire code-parts, I have to admit that this makes reading your comments way harder :)

OK, sorry for the noise.

> > I made a copy of the original database (pgsql) via CREATE DATABASE cloudswcloud2 WITH TEMPLATE cloudswcloud OWNER cloudswcloud;
> 
> Please retry with **fresh** database as well. We want to rule out state corruptions and this is another source for it. I mean, I won't be able to reproduce this with a problematic, existing database :)

OK, I'll try later and will report the results back, but please consider I'm **almost sure that this is NOT a nixos deployment related issue**, it's a status-corruption issue.

So please do not wait for this test (a new instance with a fresh database) to close this issue report.

> If you cannot trigger the issue then, I guess this is some state-corruption and thus an upstream issue.

I guess too.

I hope upstream will reply sooner or later, until now I received no comments to the upstream bug report https://github.com/nextcloud/server/issues/28581

> We can still try the following things on affected instances though:
> 
> * the `var_dump`-approach I suggested

OK, I'll try that.

> * e.g. `nextcloud-occ maintenance:repair -vvv` (perhaps with even more options that may seem helpful to you)

I've tried `maintenance:repair`, `db:add-missing-columns` (and other add-missing db subcommands) but nothing is working.

> If none of the above helps, I'd advice to set up a new instance (I mean, Nextcloud heavily relies on state and even though we've worked hard on making updates as smooth as possible, these kind of issues won't be really solvable on a distro-level then)

I know (and I'm experiencing) how much NC is status-dependant... what a pity.

...this also means that I should set up a status-corruption resistant procedure for upgrades, with backups of the filesystem **and** databases before *every* `nixos-rebuild switch --upgrade` (I was doing them only on *major* NC upgrades, but as it seems corruptions can happen also during *minor* NC upgrades).

> instructions on how to do this can be found at e.g. https://docs.nextcloud.com/server/latest/admin_manual/maintenance/migrating.html

Thank you very much @Ma27 for all you support and precious suggestions!

Happy hacking! Gio'
