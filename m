From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: Bluetooth not working (seems to be a bluez issue)
Date: Sat, 08 Apr 2023 14:15:34 +0000
Message-ID: <170573.c1500900815@nixpkgs.nixlore.dev>
In-Reply-To: <170573@nixpkgs.nixlore.dev>
References: <170573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170573#issuecomment-1500900815
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads-up, neither of these solutions worked for me (on unstable @ ac718d02867a84b42522a0ece52d841188208f2c). After doing some digging, I managed to find that the issue lies purely with the security defaults for the service file. @fogti filed https://github.com/systemd/systemd/issues/25097 upstream, which folks should follow.

In the mean time, both of the above solutions will work if you follow @fogti's suggestion and override `StateDirectory` so that systemd does not try to do anything special:
```
systemd.services."bluetooth".serviceConfig = {
  StateDirectory=""; # <<< minimal solution, applied in override.conf

  # Seems unnecessary, but useful to keep in mind if bluetooth 
  # defaults get locked down even more:
  # ReadWritePaths="/persist/var/lib/bluetooth/";
};
```
---

An aside on the differing permissions in the above solutions
Just a small note on permissions because this is usually where I look for problems. Possibly one other person will be interested and everyone else will already know this. Both,
```
environment.persistence."/persistent" = {
    directories = [ "/var/lib/bluetooth" ];
};
```
and
```
systemd.tmpfiles.rules = [
    "d /var/lib/bluetooth 700 root root - -"
];
```
have the same permissions because `StateDirectoryMode=0700` is set in the default `bluetooth.service` file -- systemd will adjust the state directory to `0700` from the perspective of the script.
