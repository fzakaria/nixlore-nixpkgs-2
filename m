From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: 4.9.1 -> 4.9.2
Date: Sun, 01 Nov 2020 10:34:43 +0000
Message-ID: <102290.r521211627@nixpkgs.nixlore.dev>
In-Reply-To: <102290@nixpkgs.nixlore.dev>
References: <102290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102290#pullrequestreview-521211627
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`filebot` fails on startup with these changes:
```
Error during startup: /nix/store/0l2k9slz98vvd19b1n4jbw9gravxra1s-filebot-4.9.2/opt/data: Read-only file system
java.lang.IllegalStateException: UserHome folder does not exist and could not be created: /nix/store/0l2k9slz98vvd19b1n4jbw9gravxra1s-filebot-4.9.2/opt/data/1000
	at net.filebot.ApplicationFolder.mkdirs(Unknown Source)
	at net.filebot.Main.main(Unknown Source)
Caused by: java.nio.file.FileSystemException: /nix/store/0l2k9slz98vvd19b1n4jbw9gravxra1s-filebot-4.9.2/opt/data: Read-only file system
	at net.filebot.ApplicationFolder.mkdir(Unknown Source)
	... 2 more
```
