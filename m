From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to change permissions of user home directory
Date: Tue, 13 Jul 2021 10:55:22 +0000
Message-ID: <129885.c878987354@nixpkgs.nixlore.dev>
In-Reply-To: <129885@nixpkgs.nixlore.dev>
References: <129885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129885#issuecomment-878987354
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, as mentioned this is a workaround to solve your problem immediately.

To permanently solve your problem we could create a new option as you mentioned, or you could add something like this to your configuration:
```
# create directory and ensure ownership+permissions on every system activation
systemd.tmpfiles.rules = [
  "/home/armoken 0755 armoken users"
];
```
Or add `mkdir` to the system activation scripts... Several options here.
