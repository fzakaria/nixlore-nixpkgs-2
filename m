From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Responder: can't get SMB related events
Date: Tue, 16 Jul 2024 17:29:20 +0000
Message-ID: <255281.c2231453082@nixpkgs.nixlore.dev>
In-Reply-To: <255281@nixpkgs.nixlore.dev>
References: <255281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255281#issuecomment-2231453082
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so i was able to fix the issues with responder.

I came up with these fixes:

```nix
(pkgs.responder.overrideAttrs (oldAttrs: rec {
      buildInputs = oldAttrs.buildInputs or [] ++ [ pkgs.openssl pkgs.coreutils ];

      installPhase = ''
        runHook preInstall

        mkdir -p $out/bin $out/share $out/share/Responder
        cp -R . $out/share/Responder

        makeWrapper ${python3.interpreter} $out/bin/responder \
          --set PYTHONPATH "$PYTHONPATH:$out/bin/Responder.py" \
          --add-flags "$out/share/Responder/Responder.py" \
          --run "mkdir -p /tmp/Responder"

        substituteInPlace $out/share/Responder/Responder.conf \
          --replace "Responder-Session.log" "/tmp/Responder/Responder-Session.log" \
          --replace "Poisoners-Session.log" "/tmp/Responder/Poisoners-Session.log" \
          --replace "Analyzer-Session.log" "/tmp/Responder/Analyzer-Session" \
          --replace "Config-Responder.log" "/tmp/Responder/Config-Responder.log" \
          --replace "Responder.db" "/tmp/Responder/Responder.db"

        runHook postInstall

        runHook postPatch
      '';

      postInstall = ''
        wrapProgram $out/bin/responder \
          --run "mkdir -p /tmp/Responder/certs && ${pkgs.openssl}/bin/openssl genrsa -out /tmp/Responder/certs/responder.key 2048 && ${pkgs.openssl}/bin/openssl req -new -x509 -days 3650 -key /tmp/Responder/certs/responder.key -out /tmp/Responder/certs/responder.crt -subj '/'"
      '';

      postPatch = ''
        if [ -f $out/share/Responder/settings.py ]; then
          substituteInPlace $out/share/Responder/settings.py \
            --replace "self.LogDir = os.path.join(self.ResponderPATH, 'logs')" "self.LogDir = os.path.join('/tmp/Responder/', 'logs')"
        fi

        if [ -f $out/share/Responder/utils.py ]; then
          substituteInPlace $out/share/Responder/utils.py \
            --replace "logfile = os.path.join(settings.Config.ResponderPATH, 'logs', fname)" "logfile = os.path.join('/tmp/Responder/', 'logs', fname)"
        fi

        if [ -f $out/share/Responder/Responder.py ]; then
          substituteInPlace $out/share/Responder/Responder.py \
            --replace "certs/responder.crt" "/tmp/Responder/certs/responder.crt" \
            --replace "certs/responder.key" "/tmp/Responder/certs/responder.key"
        fi

        if [ -f $out/share/Responder/Responder.conf ]; then
          substituteInPlace $out/share/Responder/Responder.conf \
            --replace "certs/responder.crt" "/tmp/Responder/certs/responder.crt" \
            --replace "certs/responder.key" "/tmp/Responder/certs/responder.key"
        fi
      '';
    }))
```

writing logs and certs into /tmp might not be the best idea. If anyone knows a better place it would be great if we can get this upstreamed to fix the package.

Also it is important to disable the firewall otherwise you won't be able to capture anything in responder.

```nix
networking.firewall.enable = false; # This one is necessary to expose ports to the netwok. Usefull for smbserver, responder, http.server, ...
networking.nftables.enable = false; # This one is necessary to expose ports to the netwok. Usefull for smbserver, responder, http.server, ...
  ```
  
@ca5ua1 my fixes should also temporarily solve the issues you have with Responder until it is fixed in upstream.

@fabaff How can we improve these fixes and get them into upstream?

Also as @lap1nou already mentioned it would be a good idea to somehow make the responder.conf writable by the user so the user can temporarily change settings. E.g. this is necessary when using Responder in combination with other tools like ntlmrelayx .e.g where you need to temporarily disable the HTTP and SMB servers of responder.
