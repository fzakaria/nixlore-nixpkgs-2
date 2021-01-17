From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Sun, 17 Jan 2021 21:36:04 +0000
Message-ID: <109561.c761884222@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-761884222
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No offense taken! I was just prefacing this with some context that I might need more feedback this first time. I read through the source where they read settings, and tested it. This seems to be close to the minimal configuration necessary:

```yaml
version: 1
global:
  server_name: localhost
  trusted_third_party_id_servers:
  - matrix.org
  - vector.im
  kafka:
    use_naffka: true
client_api:
  external_api:
    listen: http://[::]:8071
federation_api:
  external_api:
    listen: http://[::]:8072
media_api:
  external_api:
    listen: http://[::]:8074
sync_api:
  external_api:
    listen: http://[::]:8073
logging:
- type: file
  level: info
  params:
    path: /home/michael/.cache/log/dendrite
```
Should I replace the settings with this minimal yamltand make options for server_name and trusted_third_party_id_servers? P

I can add additional args for the ports in the systemd service, and also add these as options (so we'd have a total of 5, including dataDir).  These aren't read from the config but from the config file.

```golang
httpBindAddr   = flag.String("http-bind-address", ":8008", "The HTTP listening port for the server")
httpsBindAddr  = flag.String("https-bind-address", ":8448", "The HTTPS listening port for the server")
```

The other options I would probably want to include are 3 for paths to keys (for a total of 8), right now you can just copy the keys over to the directory made for the matrix-dendrite user.
