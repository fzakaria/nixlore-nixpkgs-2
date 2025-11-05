From: "agowa" <agowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `users.users.<name>.autoSubUidGidRange = true` creates overlapping Ids for normal and system users
Date: Wed, 05 Nov 2025 01:46:23 +0000
Message-ID: <259588.c3488760258@nixpkgs.nixlore.dev>
In-Reply-To: <259588@nixpkgs.nixlore.dev>
References: <259588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259588#issuecomment-3488760258
X-GitHub-Login: agowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One suggestion, how about changing the allocation algorithm to a much more simpler one?

As autoSubUidGidRange is listed with a default of "false" over at search.nixos.org I initially configured my system the usual way I knew from other places like when e.g. an LDAP directory is being used with:
```sh
  users.users.user = {
    …
    uid = 1000;
    subGidRanges = [
      {
        count = 65536;
        startGid = (config.users.groups.${config.users.users.user.group}.gid + 1) * 65536;
      }
    ];
    subUidRanges = [
      {
        count = 65536;
        startUid = (config.users.users.user.uid + 1) * 65536;
      }
    ];
    …
  };
```

Basically how it works is:
* The users Uid needs to be explicitly defined within the nix configuration as currently the final one that gets auto assigned is not accessible and doing `config.users.users.*.uid` will return `null` otherwise.
* The subGid is derived from the primary group of the user (all users sharing the same primary group will have the same subGidRange, this is intentional and mimiks a system with e.g. /home/* set to "*:users").
* The subUid is derived from the users Uid.
* We multiply the IDs with 65536, as each user/group gets 65536 ids allocated.
* Because Uid and Gid start with 0 this would result in uid 0 and gid 0 getting a subUid and subGid range that overlaps with the system. To avoid this we add 1 to the IDs before multiplying.
* With systemd-homed the allocatable range is 524288-1878982656 (0x80000-0x6fff0000) and as the lowest uid/gid for regular users is 1000 we land within it for all regular users. And system users don't use systemd-homed this way.

This should adequately solve the duplicate ID issue reported in here. But I'm not quite sure why the choice for the current approach within that script was made and as it looks a bit more sophisticated there may be some reasons I'm unaware off.
