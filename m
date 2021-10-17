From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sun, 17 Oct 2021 13:47:54 +0000
Message-ID: <139472.c945127547@nixpkgs.nixlore.dev>
In-Reply-To: <139472@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#issuecomment-945127547
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using `DynamicUser` and this config snippet, but I didn’t get everything working.

1. I removed the user and group definitions from the service and added `DynamicUser = true;`
  Starting signald with this config resulted in
```
Okt 17 14:56:10 lupus signald[2397785]: java.nio.file.FileAlreadyExistsException: /var/lib/signald
Okt 17 14:56:10 lupus signald[2397785]:         stacktrace…
Okt 17 14:56:10 lupus systemd[1]: signald.service: Main process exited, code=exited, status=1/FAILURE
```
2. I fixed that by changing the data directory to `dataDir = "/var/lib/private/signald";`. This way I could start signald, although it resulted in
```
Okt 17 15:27:02 lupus signald[2398712]: org.sqlite.SQLiteException: [UNKNOWN_ERROR] unknown error (attempt to write a readonly database)
```
3. Ignoring that error, I changed the mautrix-signal config to include
```nix
serviceConfig = {
  StateDirectory = [ "matrix-as-signal" "signald" ];
  JoinNamespaceOf = "signald.service";
};
```
mautrix-signal couldn’t connect to the signald socket:
```
Okt 17 15:24:09 lupus matrix-as-signal-start[2401943]: [2021-10-17 15:24:09,337] [ERROR@mausignald] Connection to /run/signald/signald.sock failed: [Errno 13] Permission denied
```
4. Adding mautrix-signal to the signald group:
```nix
serviceConfig = {
  StateDirectory = [ "matrix-as-signal" "signald" ];
  JoinNamespaceOf = "signald.service";
  SupplementaryGroups = [ "signald" ];
};
```
Now mautrix-signal was able to connect to signald.
I noticed that starting signald creates `/var/lib/signald -> /var/lib/private/signald` and owns that by the temporary signald user as it should. However, once mautrix-signal is started the content from inside `private/` is moved out to `/var/lib/signald` (not a symlink anymore) and it’s owned by `matrix-as-signal`, the user that mautrix-signal is running as. I guess this happens because of the `StateDirectory=signald` in the mautrix-signal service.

tl;dr I still can’t signald working with `DynamicUser` enabled.
