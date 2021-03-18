From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] nixos/acme regression: chown: Operation not permitted
Date: Thu, 18 Mar 2021 17:15:33 +0000
Message-ID: <115976.c802137094@nixpkgs.nixlore.dev>
In-Reply-To: <115976@nixpkgs.nixlore.dev>
References: <115976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115976#issuecomment-802137094
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completely wiped my `/var/lib/acme` directory but starting acme fails with:

```
Mar 18 18:10:38 arianvp.me acme-arianvp.me-start[17709]: + mkdir -p /var/lib/acme/acme-challenge/.well-known/acme-challenge
Mar 18 18:10:38 arianvp.me acme-arianvp.me-start[17710]: mkdir: cannot create directory ‘/var/lib/acme/acme-challenge’: Permission denied
Mar 18 18:10:38 arianvp.me systemd[1]: acme-arianvp.me.service: Main process exited, code=exited, status=1/FAILURE
Mar 18 18:10:38 arianvp.me systemd[1]: acme-arianvp.me.service: Failed with result 'exit-code'.
Mar 18 18:10:38 arianvp.me systemd[1]: Failed to start Renew ACME certificate for arianvp.me.
```

This is on 20.09.   `/var/lib/acme` does not exist yet when this is run. 

Is this the same issue in a dfiferent flavor?  i don't have any acme related state on the machine and this is the entire config:

```
  services.nginx = {
    enable = true;
    virtualHosts = {
      "arianvp.me" = {
        forceSSL = true;
        enableACME = true;
        locations."/".root = pkgs.arianvp-website;
      };
    };
  };
```
