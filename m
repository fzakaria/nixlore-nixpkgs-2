From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx file uploads now stored in /tmp/nginx_client_body, which gets removed by systemd-tmpfiles after 10 days
Date: Sun, 08 Oct 2023 20:48:35 +0000
Message-ID: <259475.c1752158271@nixpkgs.nixlore.dev>
In-Reply-To: <259475@nixpkgs.nixlore.dev>
References: <259475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259475#issuecomment-1752158271
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, @Izorkin, here is one way to reproduce.  Turns out it's related to systemd-tmpfiles, so I'm not sure whose fault it really is.

1. Set up basic configuration with a proxy:
   ```
   services.nginx = {
     enable = true;
     virtualHosts."localhost" = { locations."/".proxyPass = "http://localhost:12345"; };
   };
   ```
   (You don't need to actually have anything running on port 12345, this is just to convince nginx to accept the upload.)
2. Test a 10k upload:
   ```
   dd if=/dev/zero of=/tmp/upload_test bs=10k count=1
   curl -v -X POST --output /dev/null -F 'data=@/tmp/upload_test' http://localhost/
   ```
   You should see a `HTTP/1.1 502 Bad Gateway` response.
3. Fake an old timestamp on the `nginx_client_body` folder:
   ```
   cd /tmp/*nginx*/tmp/
   NOW=$(date)
   date -s '2023-09-01'
   rm -r nginx_client_body
   mkdir nginx_client_body
   chown nginx:nginx nginx_client_body
   date -s "$NOW"
   ```
4. Run `systemd-tmpfiles --clean` and the `nginx_client_body` folder will disappear.
5. Try the `dd` command above and get a `HTTP/1.1 500 Internal Server Error` response.
