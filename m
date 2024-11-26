From: "jtara1" <jtara1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualisation.docker.rootless.daemon.settings is not working
Date: Tue, 26 Nov 2024 00:33:36 +0000
Message-ID: <258141.c2499314050@nixpkgs.nixlore.dev>
In-Reply-To: <258141@nixpkgs.nixlore.dev>
References: <258141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258141#issuecomment-2499314050
X-GitHub-Login: jtara1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be worth trying to simplify your daemon settings to 
```
  virtualisation.docker.rootless.daemon.settings = {
    debug = true;
  };
```
just to double check for testing here.

I was able to apply the settings above, rebuild switch, and verify the changes in my docker rootless systemd user service loaded daemon.json.

---

I've been having a separate issue where I can change my nix config for docker rootless daemon settings, rebuild switch, but user `docker.service` doesn't restart. If you're having the same issue, manually restart it after every build yourself with nix config

```
  system.userActivationScripts = {
    dockerRootlessRestart.text = "${pkgs.systemd}/bin/systemctl --user restart docker.service";
  };
```
