From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.restic systemd service does not wait for network
Date: Fri, 19 Apr 2024 20:57:39 +0000
Message-ID: <196547.c2067274189@nixpkgs.nixlore.dev>
In-Reply-To: <196547@nixpkgs.nixlore.dev>
References: <196547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196547#issuecomment-2067274189
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an alternative workaround to @korfuri, the `restic` service also has a [`backupPrepareCommand`](https://search.nixos.org/options?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=backupPrepareCommand) option that you could abuse to do something like this:
```
backupPrepareCommand = ''
  while ! /run/current-system/sw/bin/ping -c 1 1.0.0.1; do
    echo "Waiting for internet connection..."
    sleep 60
  done

  echo "Internet is up, let's upload ~raccoon memes~ some backups!"
'';

```
