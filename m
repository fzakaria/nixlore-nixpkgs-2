From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 17:55:14 +0000
Message-ID: <146406.c971819539@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-971819539
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debug logs from nscd:

Resolving google.com:

```
13:01:51: handle_request: request received (Version = 2) from PID 1784734
13:01:51: 	GETFDHST
13:01:51: provide access to FD 11, for hosts
13:01:51: handle_request: request received (Version = 2) from PID 1784734
13:01:51: 	GETAI (google.com)
13:01:51: Haven't found "google.com" in hosts cache!
13:01:51: add new entry "google.com" of type GETAI for hosts to cache (first)
```

Resolving google.com (again):

```
13:01:52: handle_request: request received (Version = 2) from PID 1784742
13:01:52: 	GETFDHST
13:01:52: provide access to FD 11, for hosts
```

Resolving lechat.local (first try):

```
13:03:37: handle_request: request received (Version = 2) from PID 1784880
13:03:37: 	GETFDHST
13:03:37: provide access to FD 11, for hosts
13:03:37: handle_request: request received (Version = 2) from PID 1784880
13:03:37: 	GETAI (lechat.local)
13:03:37: Haven't found "lechat.local" in hosts cache!
13:03:42: add new entry "lechat.local" of type GETAI for hosts to cache (first)
```

Resolving lechat.local (second try):

```
13:03:43: handle_request: request received (Version = 2) from PID 1784888
13:03:43: 	GETFDHST
13:03:43: provide access to FD 11, for hosts
```

So, the logs are exactly the same... However the resolution process is definitely different.
