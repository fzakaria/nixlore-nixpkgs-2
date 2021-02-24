From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nextcloud21: init at 21.0.0, set as default version
Date: Wed, 24 Feb 2021 11:08:36 +0000
Message-ID: <113958.c784999677@nixpkgs.nixlore.dev>
In-Reply-To: <113958@nixpkgs.nixlore.dev>
References: <113958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113958#issuecomment-784999677
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally works, but:

There are some warnings regarding your setup.
 - <s>A background job is pending that checks for user imported SSL certificates. Please check back later.</s>
 - Your web server is not properly set up to resolve "/.well-known/webfinger". Further information can be found in the documentation¹.
 - Your web server is not properly set up to resolve "/.well-known/nodeinfo". Further information can be found in the documentation¹.
 - Your installation has no default phone region set. This is required to validate phone numbers in the profile settings without a country code. To allow numbers without a country code, please add "default_phone_region" with the respective ISO 3166-1 code ↗ of the region to your config file.
 - <s>The database is missing some indexes. Due to the fact that adding indexes on big tables could take some time they were not added automatically. By running "occ db:add-missing-indices" those missing indexes could be added manually while the instance keeps running. Once the indexes are added queries to those tables are usually much faster.
        Missing index "fs_size" in table "oc_filecache".
</s>
```
# nextcloud-occ db:add-missing-indices
Check indices of the share table.
Check indices of the filecache table.
Check indices of the twofactor_providers table.
Check indices of the login_flow_v2 table.
Check indices of the whats_new table.
Check indices of the cards table.
Check indices of the cards_properties table.
Check indices of the calendarobjects_props table.
Check indices of the schedulingobjects table.
Check indices of the oc_properties table.
Done.
```
<s>The missing index isn't created.</s> The warning just stayed for a while after the indicies were created. It is gone now.

[1] https://docs.nextcloud.com/server/21/go.php?to=admin-setup-well-known-URL
