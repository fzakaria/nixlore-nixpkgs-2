From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddclient.service no longer accepts configFile
Date: Thu, 09 Dec 2021 20:53:08 +0000
Message-ID: <149519.c990242583@nixpkgs.nixlore.dev>
In-Reply-To: <149519@nixpkgs.nixlore.dev>
References: <149519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149519#issuecomment-990242583
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also been having issues since #148417, but with different symptoms, and a different configuration.

```text
× ddclient.service - Dynamic DNS Client
     Loaded: loaded (/etc/systemd/system/ddclient.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Thu 2021-12-09 12:47:13 PST; 263ms ago
TriggeredBy: ● ddclient.timer
    Process: 24629 ExecStartPre=/nix/store/y2k8cd9fgl6bfz7dd38098d8g7r2wr30-ddclient-prestart (code=exited, status=0/SUCCESS)
    Process: 24634 ExecStart=/nix/store/k0r6q26qxj7z03ifzljxiz30hgdb46xp-perl5.34.0-ddclient-3.9.1/bin/ddclient -file /run/ddclient/ddclient.conf (code=exited, status=1/FAILURE)
   Main PID: 24634 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
        CPU: 109ms

Dec 09 12:47:13 e31230v5 ddclient[24634]: Use of uninitialized value $mode in bitwise and (&) at /nix/store/k0r6q26qxj7z03ifzljxiz30hgdb46xp-perl5.34.0-ddclient-3.9.1/bin/ddclient line 1168.
Dec 09 12:47:13 e31230v5 ddclient[24634]: readline() on closed filehandle FD at /nix/store/k0r6q26qxj7z03ifzljxiz30hgdb46xp-perl5.34.0-ddclient-3.9.1/bin/ddclient line 1180.
Dec 09 12:47:13 e31230v5 ddclient[24634]: stat() on closed filehandle FD at /nix/store/k0r6q26qxj7z03ifzljxiz30hgdb46xp-perl5.34.0-ddcålient-3.9.1/bin/ddclient line 1167.
Dec 09 12:47:13 e31230v5 ddclient[24634]: Use of uninitialized value $mode in bitwise and (&) at /nix/store/k0r6q26qxj7z03ifzljxiz30hgdb46xp-perl5.34.0-ddclient-3.9.1/bin/ddclient line 1168.
Dec 09 12:47:13 e31230v5 ddclient[24634]: readline() on closed filehandle FD at /nix/store/k0r6q26qxj7z03ifzljxiz30hgdb46xp-perl5.34.0-ddclient-3.9.1/bin/ddclient line 1180.
Dec 09 12:47:13 e31230v5 ddclient[24634]: WARNING:  file /run/ddclient/ddclient.conf: Cannot open file '/run/ddclient/ddclient.conf'. (Permission denied)
Dec 09 12:47:13 e31230v5 ddclient[24634]: WARNING:  file /run/ddclient/ddclient.conf: Cannot open file '/run/ddclient/ddclient.conf'. (Permission denied)
Dec 09 12:47:13 e31230v5 systemd[1]: ddclient.service: Main process exited, code=exited, status=1/FAILURE
Dec 09 12:47:13 e31230v5 systemd[1]: ddclient.service: Failed with result 'exit-code'.
Dec 09 12:47:13 e31230v5 systemd[1]: Failed to start Dynamic DNS Client.
warning: error(s) occurred while switching to the new configuration
```

```nix
  services.ddclient = {
    enable = true;
    passwordFile = "/path/to/pass";
    server = "dynamicdns.park-your-domain.com";
    protocol = "namecheap";
    use = "web";
    username = "my.domain";
    domains = [ "@" "*" ];
    package = unstable.ddclient;
  };
```

If I use the service without the changes in #148417 it works as expected.
