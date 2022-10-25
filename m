From: "lgoette" <lgoette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mosquitto hashedPasswordFile
Date: Tue, 25 Oct 2022 16:27:08 +0000
Message-ID: <197758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197758
X-GitHub-Login: lgoette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Bug occurs when someone is using a hashed password File to setup the mosquitto mqtt broker. The hashed file should contain just the hashed password and no user. But when someone creates it with `mosquitto_passwd` command as it is described in the infobox of the [option](https://search.nixos.org/options?channel=unstable&show=services.mosquitto.listeners.*.users.%3Cname%3E.hashedPasswordFile&from=0&size=50&sort=relevance&type=packages&query=mosquitto) it generates a file containing the following `<username>:<hashed password>` But during the buildprocess the nix package reads the hashed password and combines it with the username from the nix config. But when the file is generated with the mosquitto command, it leads to the username beeing twice in the combined passwd file mosquitto wants to use and that leads to an error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. generate an hashed passwd file with `mosquitto_passwd -c <filename> <user>` using the `mosquitto` package (I did it in a nix-shell `nix-shell -p mosquitto`)
2. use that file by setting the path in your mosquitto nix-config with the option [services.mosquitto.listeners.*.users.<name>.hashedPasswordFile](https://search.nixos.org/options?channel=unstable&show=services.mosquitto.listeners.*.users.%3Cname%3E.hashedPasswordFile&from=0&size=50&sort=relevance&type=packages&query=mosquitto)
3. look at the log of the mosquitto service. It says "Invalid password hash". If you look at the file "/var/lib/mosqitto/passwd-0" (in my case) you can see that it was generated with double username in front.

### Expected behavior
The Package should detect if a username is given or not and just add it if it wasn't given in the file. Also a possibility for just one passwordfile would be nice because thats the way mosquitto wants it and the files are combined by a script anyway. (Just my opinion there could be a reason for not doing it like this)

### Notify maintainers
@pennae

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.20220610.8b66e3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/store/0xnpkz5am6nrvnbphlg81izwd9dmbzfl-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197758
