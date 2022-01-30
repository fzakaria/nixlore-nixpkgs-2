From: "isker" <isker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invidious: startup fails with local database due to auth failures
Date: Sun, 30 Jan 2022 06:17:12 +0000
Message-ID: <157361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157361
X-GitHub-Login: isker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
With default configuration of [Invidious](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/invidious.nix), startup fails due to auth problems setting up the postgres database for the service.

Full invidious.service logs:
```
Jan 30 01:06:01 systemd[1]: Started Invidious (An alternative YouTube front-end).
Jan 30 01:06:01 invidious-start[142062]: Unhandled exception:  (DB::ConnectionRefused)
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '__crystal_main'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in 'main'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libc.so.6 in '__libc_start_main'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '_start'
Jan 30 01:06:01 invidious-start[142062]:   from ???
Jan 30 01:06:01 invidious-start[142062]: Caused by: Peer authentication failed for user "kemal" (PQ::PQError)
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '??'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '__crystal_main'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in 'main'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/41dj1v3qz9a5kjncpkxhmq50yg9r24dn-glibc-2.33-62/lib/libc.so.6 in '__libc_start_main'
Jan 30 01:06:01 invidious-start[142062]:   from /nix/store/x5fc02s9nq1qxrr2fgzpgqq1vckzb47i-invidious-unstable-2021-11-08/bin/invidious in '_start'
Jan 30 01:06:01 invidious-start[142062]:   from ???
Jan 30 01:06:01 systemd[1]: invidious.service: Main process exited, code=exited, status=1/FAILURE
Jan 30 01:06:01 systemd[1]: invidious.service: Failed with result 'exit-code'.
```
Relevant part of postgresql.service logs:
```
Jan 30 01:06:01 postgres[142078]: [142078] LOG:  could not look up local user ID 65186: user does not exist
Jan 30 01:06:01 postgres[142078]: [142078] FATAL:  Peer authentication failed for user "kemal"
Jan 30 01:06:01 postgres[142078]: [142078] DETAIL:  Connection matched pg_hba.conf line 1: "local invidious kemal peer map=invidious"
```
I am not sure what this exactly indicates.  Perhaps related to the systemd `DynamicUser` or `PrivateUsers` settings?

### Steps To Reproduce
`services.invidious.enable = true;` seems to be sufficient.

### Expected behavior
Invidious can authenticate with the automatically created local postgres database.

### Notify maintainers

@sbruder I'm curious how you're configuring this service - are you not using a local database?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157361
