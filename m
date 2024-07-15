From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Responder: can't get SMB related events
Date: Mon, 15 Jul 2024 19:47:40 +0000
Message-ID: <255281.c2229259710@nixpkgs.nixlore.dev>
In-Reply-To: <255281@nixpkgs.nixlore.dev>
References: <255281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255281#issuecomment-2229259710
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff I am having the same issues. 

Responder cannot listen on the SSL ports 636, 443, 5986 although these ports are not occupied.

```bash
[!] Error starting SSL server on port 636, check permissions or other servers running.
[!] Error starting SSL server on port 443, check permissions or other servers running.
[!] Error starting SSL server on port 5986, check permissions or other servers running.
```

I am also not seeing any SMB related events in Responder.

I tried to fix the package by doing an override like so:

```nix
responder = prev.responder.overrideAttrs (oldAttrs: {
          
          buildInputs = oldAttrs.buildInputs or [] ++ [ pkgs.openssl ];

          postPatch = ''
            if [ -f Responder/settings.py ]; then
              substituteInPlace Responder/settings.py \
                --replace "self.LogDir = os.path.join(self.ResponderPATH, 'logs')" "self.LogDir = os.path.join('/tmp/Responder/', 'logs')"
            fi

            if [ -f Responder/utils.py ]; then
              substituteInPlace Responder/utils.py \
                --replace "logfile = os.path.join(settings.Config.ResponderPATH, 'logs', fname)" "logfile = os.path.join('/tmp/Responder/', 'logs', fname)"
            fi

            if [ -f Responder/Responder.py ]; then
              substituteInPlace Responder/Responder.py \
                --replace "certs/responder.crt" "/tmp/Responder/certs/responder.crt" \
                --replace "certs/responder.key" "/tmp/Responder/certs/responder.key"
            fi
          '';

          postBuild = ''
            mkdir -p $out/tmp/Responder/certs
            ${pkgs.openssl}/bin/openssl genrsa -out $out/tmp/Responder/certs/responder.key 2048
            ${pkgs.openssl}/bin/openssl req -new -x509 -days 3650 -key $out/tmp/Responder/certs/responder.key -out $out/tmp/Responder/certs/responder.crt -subj "/"
          '';

        });
```

But that does not seem to change anything.
