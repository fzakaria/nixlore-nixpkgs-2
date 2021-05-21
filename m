From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: use libwebsockets 4.x
Date: Fri, 21 May 2021 19:34:15 +0000
Message-ID: <123917.c846203036@nixpkgs.nixlore.dev>
In-Reply-To: <123917@nixpkgs.nixlore.dev>
References: <123917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123917#issuecomment-846203036
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this doesn't seem to work. Converted to draft PR.

I've tried this in the following way:

```
# mosquitto.conf
log_type debug
listener 9001
protocol websockets
```

With the change to 4.x:
```
$ mosquitto -c mosquitto.conf -v
1621625844: mosquitto version 2.0.10 starting
1621625844: Config loaded from mosquitto.conf.
1621625844: Opening websockets listen socket on port 9001.
1621625844: Error: Unable to start any listening sockets, exiting.
```

Without the change (with libwebsockets 3.1):
```
$ mosquitto -c mosquitto.conf -v
1621625919: mosquitto version 2.0.10 starting
1621625919: Config loaded from mosquitto.conf.
1621625919: Opening websockets listen socket on port 9001.
1621625919: mosquitto version 2.0.10 running
```
