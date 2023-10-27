From: "jmendels" <jmendels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Fri, 27 Oct 2023 18:49:40 +0000
Message-ID: <218061.c1783362548@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1783362548
X-GitHub-Login: jmendels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've run into this bug too. I'll add that DynamicUsers=true also stops the photoprism-manage script created by the module in the storagePath directory from doing anything useful, even when run by the photoprism user, since only the transient user created by systemd is able to access any of the directories this script is meant to operate on. So, for instance, "./photoprism-manage index [path]" fails because everything under the storage path is read-only for the photoprism user. Even when executed as root the script fails (I don't fully understand why). Feel free to let me know if I should open a separate issue for this.
