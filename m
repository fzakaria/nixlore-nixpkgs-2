From: "treed" <treed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: config is seemingly garbage-collected
Date: Wed, 10 Jan 2024 23:07:11 +0000
Message-ID: <169733.c1885888651@nixpkgs.nixlore.dev>
In-Reply-To: <169733@nixpkgs.nixlore.dev>
References: <169733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169733#issuecomment-1885888651
X-GitHub-Login: treed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I was planning to do that soon to fix things. (Which it did, BTW.) The target changed:
```
  File: /var/lib/nextcloud/config/override.config.php -> /nix/store/x7866iq7xix70afyfw50py9k81iy3h24-nextcloud-config.php
```
Here's the script, except I redacted the domain name on the last line, on the off chance some bots scrape it and start trying to connect or something:
```
#!/nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash
set -e
if [ ! -r "/run/keys/nextcloud-pgsql-root-pw" ]; then
  echo "dbpassFile /run/keys/nextcloud-pgsql-root-pw is not readable by nextcloud:nextcloud! Aborting..."
  exit 1
fi
if [ -z "$(</run/keys/nextcloud-pgsql-root-pw)" ]; then
  echo "dbpassFile /run/keys/nextcloud-pgsql-root-pw is empty!"
  exit 1
fi

if [ ! -r "/run/keys/nextcloud-admin-pw" ]; then
  echo "adminpassFile /run/keys/nextcloud-admin-pw is not readable by nextcloud:nextcloud! Aborting..."
  exit 1
fi
if [ -z "$(</run/keys/nextcloud-admin-pw)" ]; then
  echo "adminpassFile /run/keys/nextcloud-admin-pw is empty!"
  exit 1
fi

ln -sf /nix/store/ay71npxcw8gafabr4vaxsn6pkbdm5xmc-nextcloud-27.1.4/apps /var/lib/nextcloud/

# Install extra apps
ln -sfT \
  /nix/store/zwjlh8fjgris2s7hlhb3zyqzaaa2wfk8-nix-apps \
  /var/lib/nextcloud/nix-apps

# create nextcloud directories.
# if the directories exist already with wrong permissions, we fix that
for dir in /var/lib/nextcloud/config /var/lib/nextcloud/data /var/lib/nextcloud/store-apps /var/lib/nextcloud/nix-apps; do
  if [ ! -e $dir ]; then
    install -o nextcloud -g nextcloud -d $dir
  elif [ $(stat -c "%G" $dir) != "nextcloud" ]; then
    chgrp -R nextcloud $dir
  fi
done

ln -sf /nix/store/x7866iq7xix70afyfw50py9k81iy3h24-nextcloud-config.php /var/lib/nextcloud/config/override.config.php

# Do not install if already installed
if [[ ! -e /var/lib/nextcloud/config/config.php ]]; then
  export DBPASS="$(<"/run/keys/nextcloud-pgsql-root-pw")"
export ADMINPASS="$(<"/run/keys/nextcloud-admin-pw")"
/nix/store/fnmpryp3q4r6my4i6bplj01zj448fwdf-nextcloud-occ/bin/nextcloud-occ maintenance:install \
    --admin-pass "$ADMINPASS" \
    --admin-user "root" \
    --data-dir "/var/lib/nextcloud/data" \
    --database "pgsql" \
    --database-host "postgresql.service.consul" \
    --database-name "nextcloud" \
    --database-pass "$DBPASS" \
    --database-user "nextcloud"

fi

/nix/store/fnmpryp3q4r6my4i6bplj01zj448fwdf-nextcloud-occ/bin/nextcloud-occ upgrade

/nix/store/fnmpryp3q4r6my4i6bplj01zj448fwdf-nextcloud-occ/bin/nextcloud-occ config:system:delete trusted_domains



/nix/store/fnmpryp3q4r6my4i6bplj01zj448fwdf-nextcloud-occ/bin/nextcloud-occ config:system:set trusted_domains \
  0 --value="-DOMAIN-"
```
