From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Sun, 02 Aug 2020 03:48:06 +0000
Message-ID: <93654.c667622393@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-667622393
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix Already, redid the commits as per your suggestion. One for the package update.One for the module.

For the module there's a... fairly gnarly shellscript in the PreStart stage of the service.
It'll:
* ensure there's a dir of /var/lib/jellyfin/database/db_version
* if the version is 10.6.1 (commit where the breaking change occurs) just copy over the database into the correct database/db_version dir.
* If it's not equal to that version (presumed greater since we didn't track it till this update)
  * Get all the db versions, and reverse sort them to get the latest version (Maybe use the version sort flag here?)
  * loop through and check if the version dir is actually a dir.
  * check if the version dir has contents
  * copies them to the new db_version dir if it does have contents.

Thoughts?
