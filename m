From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audiotube 23.04 broken
Date: Tue, 25 Apr 2023 19:31:03 +0000
Message-ID: <228179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228179
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Audiotube 23.04 doesn't open.

### Steps To Reproduce
1. Run audiotube

### Expected behavior
It works

### Additional context

Cli output when running audiotube:

```console
asyncdatabase: Checking whether migration "2022-05-20-194850_init" is already applied
asyncdatabase: … yes
asyncdatabase: Checking whether migration "2022-05-25-212054_playlists" is already applied
asyncdatabase: … yes
asyncdatabase: Migrations finished
asyncdatabase: Running "select distinct (search_query) from searches order by search_id desc"
asyncdatabase: Running "select * from favourites natural join songs order by favourites.rowid desc"
asyncdatabase: Running "select * from played_songs natural join songs"
asyncdatabase: Running "select * from played_songs natural join songs order by plays desc limit 10"
QQmlApplicationEngine failed to load component
qrc:/main.qml:246:5: Type PlayerFooter unavailable
qrc:/PlayerFooter.qml:190:9: Type MaximizedPlayerPage unavailable
qrc:/MaximizedPlayerPage.qml:618:25: Type ShareMenu unavailable
qrc:/ShareMenu.qml:11:1: module "org.kde.purpose" is not installed
SSLError: HTTPSConnectionPool(host='music.youtube.com', port=443): Max retries exceeded with url: / (Caused by SSLError(SSLError(0, 'unknown error (_ssl.c:3063)')))

At:
  /nix/store/1npyhv86qw17f7iq4nz5hsmpv84q9wml-python3.10-requests-2.28.2/lib/python3.10/site-packages/requests/adapters.py(563): send
  /nix/store/1npyhv86qw17f7iq4nz5hsmpv84q9wml-python3.10-requests-2.28.2/lib/python3.10/site-packages/requests/sessions.py(701): send
  /nix/store/1npyhv86qw17f7iq4nz5hsmpv84q9wml-python3.10-requests-2.28.2/lib/python3.10/site-packages/requests/sessions.py(587): request
  /nix/store/1npyhv86qw17f7iq4nz5hsmpv84q9wml-python3.10-requests-2.28.2/lib/python3.10/site-packages/requests/api.py(59): request
  /nix/store/1npyhv86qw17f7iq4nz5hsmpv84q9wml-python3.10-requests-2.28.2/lib/python3.10/site-packages/requests/api.py(73): get
  /nix/store/4q93ivhrkfhj87wr5k94b5byrnj3cjjj-python3.10-ytmusicapi-0.25.1/lib/python3.10/site-packages/ytmusicapi/ytmusic.py(150): _send_get_request
  /nix/store/4q93ivhrkfhj87wr5k94b5byrnj3cjjj-python3.10-ytmusicapi-0.25.1/lib/python3.10/site-packages/ytmusicapi/helpers.py(37): get_visitor_id
  /nix/store/4q93ivhrkfhj87wr5k94b5byrnj3cjjj-python3.10-ytmusicapi-0.25.1/lib/python3.10/site-packages/ytmusicapi/ytmusic.py(101): __init__
```

### Notify maintainers


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.11-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230423.e78d25d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(user): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/lyaypyw1xhd1h8ianv6siqm3j1wq51cg-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228179
