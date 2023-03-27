From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic: 3be953161026 -> 0af598651e33
Date: Mon, 27 Mar 2023 12:04:00 +0000
Message-ID: <207248.c1485023265@nixpkgs.nixlore.dev>
In-Reply-To: <207248@nixpkgs.nixlore.dev>
References: <207248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207248#issuecomment-1485023265
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmmmm, are we still unable to run QUIC and HTTP/2 side by side?

Example:
```
  server {
    listen 0.0.0.0:443 quic reuseport ;
    listen 0.0.0.0:443 http2 ssl reuseport ;
...
  server {
    listen 0.0.0.0:443 quic ;
    listen 0.0.0.0:443 http2 ssl ;
```
