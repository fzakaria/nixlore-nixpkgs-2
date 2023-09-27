From: "stelcodes" <stelcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: support syncthing gui and api over unix sockets
Date: Wed, 27 Sep 2023 23:45:31 +0000
Message-ID: <247343.c1738248521@nixpkgs.nixlore.dev>
In-Reply-To: <247343@nixpkgs.nixlore.dev>
References: <247343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247343#issuecomment-1738248521
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if anyone want to test curl commands with a local unix socket HTTP server here's a quick and dirty python script:
```python
from socketserver import UnixStreamServer, StreamRequestHandler
import sys

class Handler(StreamRequestHandler):
    def handle(self):
        while True:
            msg = self.rfile.readline().strip()
            if msg:
                print("Data Recieved from client is: {}".format(msg))
            else:
                return

if __name__ == "__main__":
    with UnixStreamServer(sys.argv[1], Handler) as server:
        server.serve_forever()
```
Just run `python <script> /tmp/foo`
